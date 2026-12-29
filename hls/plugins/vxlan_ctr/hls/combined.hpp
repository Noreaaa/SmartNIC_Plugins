// SPDX-License-Identifier: Apache-2.0
#pragma once
#include <ap_axi_sdata.h>
#include <hls_stream.h>
#include "../../ctr_unified/hls/aes.hpp"

typedef ap_axiu<512,0,0,0> Beat;
typedef hls::stream<Beat> Axis;
typedef ap_uint<128> Block;

// Numeric fields use network order. AXIS byte zero occupies bits 7:0.
template<int N> ap_uint<N> reverse_bytes(ap_uint<N> x) {
    ap_uint<N> y;
    for (int i=0;i<N/8;i++) {
#pragma HLS UNROLL
        y.range(i*8+7,i*8)=x.range(N-i*8-1,N-i*8-8);
    }
    return y;
}

static ap_uint<16> checksum(ap_uint<160> ip) {
    ap_uint<20> s=0;
    for (int i=0;i<10;i++) {
#pragma HLS UNROLL
        s+=ip.range(i*16+15,i*16);
    }
    s=(s&65535)+(s>>16);
    return ~(ap_uint<16>)((s&65535)+(s>>16));
}

static Beat beat(ap_uint<512> d, int n, bool last) {
    Beat b;
    b.data=d;
    b.keep=~ap_uint<64>(0)>>(64-n);
    b.strb=b.keep;
    b.last=last;
    return b;
}

// A packet has dense TKEEP, a 28-byte prefix and a trusted 14-bit frame length.
// Both endpoints must use identical directional configuration and packet order.
template<bool TX>
void packet(Axis& in, Axis& out, Block key, ap_uint<64> epoch,
            ap_uint<48> src_mac, ap_uint<48> dst_mac,
            ap_uint<32> src_ip, ap_uint<32> dst_ip, ap_uint<24> vni) {
    static ap_uint<48> seq=0;
    // Stop accepting packets before sequence wrap. Reconfigure with a fresh epoch.
    if (seq==~ap_uint<48>(0)) return;
    Beat a=in.read(), b;
    int len=a.data.range(37,24);
    ap_uint<224> meta=a.data.range(223,0);
    bool pair=!TX && !a.last;
    if (pair) b=in.read();
    bool ipv4=a.data.range(335,320)==8 && a.data.range(343,336)==0x45;
    bool match;
    ap_uint<112> eth=(dst_mac,src_mac,ap_uint<16>(0x0800));
    if (TX) {
        match=ipv4 && len>=54 && len<=16333 && a.keep.and_reduce()
              && a.data.range(415,408)==6;
    } else {
        match=false;
        if (pair && len>=104 && a.keep.and_reduce() && b.keep.range(13,0)==0x3fff) {
            ap_uint<160> ip=reverse_bytes<160>(a.data.range(495,336));
            ap_uint<112> tail=reverse_bytes<112>(b.data.range(111,0));
            match=ipv4 && reverse_bytes<112>(a.data.range(335,224))==eth
                && ip.range(143,128)==len-14 && (ip.range(111,96)&0xbfff)==0
                && ip.range(87,80)==17 && checksum(ip)==0
                && ip.range(63,32)==src_ip && ip.range(31,0)==dst_ip
                && tail.range(111,96)==4789 && tail.range(95,80)==len-34
                && tail.range(79,64)==0 && tail.range(63,32)==0x08000000
                && tail.range(31,8)==vni && tail.range(7,0)==0;
        }
    }
    if (!match) {
        out.write(a);
        if (pair) out.write(b);
        bool end=pair ? bool(b.last) : bool(a.last);
        while (!end) {
            Beat z=in.read();
            out.write(z);
            end=z.last;
        }
        return;
    }

    ap_uint<1024> input=0;
    ap_uint<640> output=0;
    int have,used;
    bool last;
    if (TX) {
        meta.range(37,24)=len+50;
        ap_uint<160> ip=(ap_uint<16>(0x4500),ap_uint<16>(len+36),
                         ap_uint<32>(0),ap_uint<16>(0x4011),ap_uint<16>(0),src_ip,dst_ip);
        ip.range(79,64)=checksum(ip);
        ap_uint<400> hdr=(eth,ip,ap_uint<16>(49152),ap_uint<16>(4789),
                          ap_uint<16>(len+16),ap_uint<16>(0),ap_uint<32>(0x08000000),vni,ap_uint<8>(0));
        ap_uint<624> prefix=(reverse_bytes<400>(hdr),meta);
        out.write(beat(prefix.range(511,0),64,false));
        output=prefix>>512;
        used=14;
        input=a.data>>224;
        have=36;
        last=a.last;
    } else {
        meta.range(37,24)=len-50;
        output=meta;
        used=28;
        input=b.data>>112;
        have=50;
        last=b.last;
    }

    xf::security::aesEnc<128> aes;
    Block k=reverse_bytes<128>(key);
    aes.updateKey(k);
    int remaining=TX ? len : len-50;
    ap_uint<16> block=0;
    // Consume one aligned AES block at a time. Buffer at most two input beats.
    while (remaining>0) {
        int n=remaining<16 ? remaining : 16;
        if (have<n && !last) {
            Beat z=in.read();
            input |= ap_uint<1024>(z.data)<<(8*have);
            have+=64;
            last=z.last;
        }
        Block counter=(epoch,seq,block);
        Block stream;
        aes.process(reverse_bytes<128>(counter),k,stream);
        Block result=Block(input)^stream;
        output |= ap_uint<640>(result)<<(8*used);
        input>>=128;
        have-=n;
        used+=n;
        remaining-=n;
        ++block;
        if (used>=64) {
            out.write(beat(output.range(511,0),64,remaining==0 && used==64));
            output>>=512;
            used-=64;
        }
    }
    if (used) out.write(beat(output.range(511,0),used,true));
    ++seq;
}
