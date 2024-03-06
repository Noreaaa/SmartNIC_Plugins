// SPDX-License-Identifier: Apache-2.0
// X-SPDX-Copyright-Text: (c) Copyright 2021 Xilinx, Inc.

#include <stdint.h>
#include <iostream>
#include <fstream>
#include <cassert>

#include "ap_int.h"
#include "ap_axi_sdata.h"
#include "hls_stream.h"

#include "general_def.hpp"
extern "C" void pkt_fwd(uint16_t table[256],
                        // XXX: for HLS to create writable reg in AXI-MM, udpDestPort must be an array.
                        uint16_t udpDestPort[4],
                        uint32_t latch[16],
                        hls::stream<ap_axiu<AXIS_DATA_WIDTH, 0, 0, 0> >& inStrm,
                        hls::stream<ap_axiu<AXIS_DATA_WIDTH, 0, 0, 0> >& outStrm
                       );


/**
 * @brief put 16bit value in network byte order.
 */
uint16_t net_order(uint16_t v) {
    return ((v << 8) | (v >> 8));
}
ap_uint<16> gen_checksum(ap_uint<160> IP_header){	
    ap_uint<20> sum = 0;
    ap_uint<16> tmp;
    for (int i = 0; i < 10; i++){
	    if(i == 5)
		    continue;
	    else{
		    tmp = IP_header.range(15 + 16*i, 16*i);
		    sum += tmp;

	    }
    }
    while(sum.range(19,16) != 0){
    	ap_uint<4> tmp = sum.range(19,16);
	sum.range(19,16) = 0;
	sum = sum.range(15,0) + tmp;
    }
    return ~sum.range(15,0);

}

bool validate_checksum(ap_uint<160> IP_header){
	ap_uint<20> sum = 0;
	ap_uint<16> tmp;
	for(int i = 0; i < 10; i++){
		tmp = IP_header.range(15 + 16*i, 16*i);
		sum += tmp;
	}
	ap_uint<4> carryout;
	carryout = sum.range(19, 16);
	sum += carryout;
	if (sum.range(15, 0) == 0xffff)
		return true;
	return false;
}
/**
 *
 * @brief Generates one pkt based on the information provided.
 *
 * @param action_ID action ID.
 * @param table_key table key.
 * @param dest_ip_port destination UDP port.
 * @param total_len total length of the pkt in bytes.
 * @param valid: generate valid header or not.
 * @param data_ptr output packet data.
 *
 * @return number of transfer of this packet.
 */
int gen_pkt(uint8_t action_ID,
            uint8_t table_key,
            uint16_t dest_ip_port,
            uint32_t total_len,
            bool valid,
            bool udp,
            bool tcp,
            ap_uint<AXIS_DATA_WIDTH>* data_ptr,
            ap_uint<AXIS_KEEP_WIDTH>* keep_ptr) {
    // XXX: how many header lines and where to split them is related to AXIS_DATA_WIDTH
    assert(AXIS_DATA_WIDTH == 512);

    ap_uint<AXIS_DATA_WIDTH> header1 = 0;
    ap_uint<AXIS_DATA_WIDTH> header2 = 0;
    header1.range(OFFSET_META_CH_LEN + LEN_META_CH_LEN - 1, OFFSET_META_CH_LEN) = total_len;
	if (valid) {
        static_assert(LEN_ETHER_TYPE == 16);
        header1.range(227, 224) = 0xf;
	// insert ethernet type 
    	header1.range(OFFSET_ETHER_TYPE + LEN_ETHER_TYPE - 1, OFFSET_ETHER_TYPE) = net_order(0x0800);
        // insert IP version
		header1.range(OFFSET_IP_VERSION + LEN_IP_VERSION - 1, OFFSET_IP_VERSION) = 4;
        // insert IP header len
		header1.range(OFFSET_IP_HEADER_LEN + LEN_IP_HEADER_LEN - 1, OFFSET_IP_HEADER_LEN) = 5;
        // insert IP protocol version
        if(udp)
		  header1.range(OFFSET_IP_PROTOCOL + LEN_IP_PROTOCOL - 1, OFFSET_IP_PROTOCOL) = 17;
        else if(tcp){
            header1.range(OFFSET_IP_PROTOCOL + LEN_IP_PROTOCOL - 1, OFFSET_IP_PROTOCOL) = 6;
            header1.range(511, 496) = net_order(0xffff);
        }
        //insert IP address for testing 0x1234123412341234 for src and 99.99.99.2 for dst
        header1.range(OFFSET_IP + OFFSET_IP_SRC_ADDR + 15, OFFSET_IP + OFFSET_IP_SRC_ADDR) = net_order(0x1234);
        header1.range(OFFSET_IP + OFFSET_IP_SRC_ADDR + 31, OFFSET_IP + OFFSET_IP_SRC_ADDR + 16) = net_order(0x1234);
        header1.range(OFFSET_IP + OFFSET_IP_DST_ADDR + 15, OFFSET_IP + OFFSET_IP_DST_ADDR) = net_order(0x5678);
        header1.range(OFFSET_IP + OFFSET_IP_DST_ADDR + 31, OFFSET_IP + OFFSET_IP_DST_ADDR + 16) = net_order(0x5678);
       
	// insert IP totol len
		header1.range(OFFSET_IP_TOTAL_LEN + LEN_IP_TOTAL_LEN - 1, OFFSET_IP_TOTAL_LEN) = net_order(total_len - 42);
        static_assert(LEN_UDP_DEST_PORT == 16);
	// insert IP checksum
     //           header1.range(OFFSET_IP_CHECKSUM + LEN_IP_CHECKSUM - 1, OFFSET_IP_CHECKSUM) =
	//	       	gen_checksum(header1.range(OFFSET_IP + LEN_IP_HEADER - 1, OFFSET_IP));
        // insert UDP port 
		header2.range(OFFSET_UDP_DEST_PORT + LEN_UDP_DEST_PORT - 1, OFFSET_UDP_DEST_PORT) = net_order(dest_ip_port);
    }
    if (tcp){
        for(int i = 0; i < 144; ++i)
            header2[i] = 1;
    }
    for (int i = 144; i < AXIS_DATA_WIDTH; ++i) {
        	// fill packet payload with 1
            if ( i % 64 < 4 ) 
			    header2[i] = 1;
            else
                header2[i] = 0;
    }

    int total_xfer = total_len / (AXIS_DATA_WIDTH / 8) + ((total_len % (AXIS_DATA_WIDTH / 8)) > 0);
    std::cout << "total_xfer: " << total_xfer << std::endl;
    assert(!valid || (total_xfer >= 2));

    int left_byte = total_len;
    for (int i = 0; i < total_xfer; i++) {
        ap_uint<AXIS_DATA_WIDTH> tmp;
        if (i == 0) {
            tmp = header1;
        } else if (i == 1) {
            tmp = header2;
        } else {
	    for (int j = 0; j < 64; j++) {
		    tmp.range(j*8 + 7, j*8) = j;
	    } 
        }
        *data_ptr++ = tmp;
        if (left_byte >= AXIS_KEEP_WIDTH) {
            *keep_ptr++ = ~ap_uint<AXIS_KEEP_WIDTH>(0);
            left_byte -= AXIS_KEEP_WIDTH; // DROP
        } else {
            ap_uint<AXIS_KEEP_WIDTH> keep = 0;
            for (int i = 0; i < left_byte; i++) {
                keep[i] = 1;
            }
            *keep_ptr++ = keep;
        }
    }
    return total_xfer; // number of transfer in this pkt
}
int read_pkt(const std::string& fname, ap_uint<AXIS_DATA_WIDTH>* dp, ap_uint<AXIS_KEEP_WIDTH>* keep) {
    int total_xfer = 0;

    std::ifstream f(fname, std::ios::in | std::ios::binary | std::ios::ate);
    unsigned frame_size = f.tellg(); // metadata not included.

    ap_uint<AXIS_DATA_WIDTH> t = 0;
    ap_uint<AXIS_KEEP_WIDTH> k = 0;
    int tn = 0; // byte num in `t`

    static_assert(LEN_PACKET_META <= AXIS_DATA_WIDTH);
    unsigned meta_size = LEN_PACKET_META / 8;
    t.range(LEN_META_CH_LEN - 1 + OFFSET_META_CH_LEN, OFFSET_META_CH_LEN) = meta_size + frame_size;
    // TODO fill other bits in metadata.
    tn = meta_size;
    for (int i = 0; i < tn; i++) {
        k[i] = 1;
    }

    f.seekg(std::ios::beg);
    char c;
    while (f.read(&c, 1)) {
        unsigned u = c;
        u &= 0xff;
        t.range(7 + 8 * tn, 8 * tn) = u;
        k[tn] = 1;
        if (tn == AXIS_DATA_WIDTH / 8 - 1) {
            dp[total_xfer] = t;
            keep[total_xfer] = k;
            total_xfer++;
            tn = 0;
            t = 0;
            k = 0;
        } else {
            tn++;
        }
    }
    if (tn != 0) {
        dp[total_xfer] = t;
        keep[total_xfer] = k;
        total_xfer++;
    }
    f.close();
    return total_xfer;
}

void print_pkt(ap_uint<AXIS_DATA_WIDTH>* dp, ap_uint<AXIS_KEEP_WIDTH>* keep, int32_t sz, int i) {
    std::cout << "packet " << i << ":" << std::endl;
    for (int j = 0; j < sz; ++j) {
        ap_uint<AXIS_DATA_WIDTH> t = dp[j];
        for (int n = 0; n < AXIS_DATA_WIDTH / 8; ++n) {
            unsigned u = t.range(7 + 8 * n, 8 * n).to_uint();
            std::cout << " " << std::hex << std::setw(2) << std::setfill('0') << u << std::dec;
        }
        std::cout << std::endl;
        ap_uint<AXIS_KEEP_WIDTH> k = keep[j];
        for (int n = 0; n < AXIS_DATA_WIDTH / 8; ++n) {
            bool u = k[n];
            std::cout << "  " << std::hex << u << std::dec;
        }
        std::cout << std::endl;
    }
}

void push_stream(hls::stream<ap_axiu<AXIS_DATA_WIDTH, 0, 0, 0> >& in_strm,
                 ap_uint<AXIS_DATA_WIDTH>* dp,
                 ap_uint<AXIS_KEEP_WIDTH>* keep,
                 int sz) {
    for (int i = 0; i < sz; ++i) {
        ap_axiu<AXIS_DATA_WIDTH, 0, 0, 0> d;
        d.data = dp[i];
        d.keep = keep[i];
        d.last = (i == sz - 1);
        in_strm.write(d);
    }
}

int main(int argc, const char* argv[]) {
    std::cout << "OFFSET_PACKET_META    = " << OFFSET_PACKET_META << std::endl;
    std::cout << "OFFSET_META_CH_LEN    = " << OFFSET_META_CH_LEN << std::endl;
    std::cout << "OFFSET_ETHER_TYPE     = " << OFFSET_ETHER_TYPE << std::endl;
    std::cout << "OFFSET_IP_VERSION     = " << OFFSET_IP_VERSION << std::endl;
    std::cout << "OFFSET_IP_HEADER_LEN  = " << OFFSET_IP_HEADER_LEN << std::endl;
    std::cout << "OFFSET_IP_TOTAL_LEN   = " << OFFSET_IP_TOTAL_LEN << std::endl;
    std::cout << "OFFSET_IP_PROTOCOL    = " << OFFSET_IP_PROTOCOL << std::endl;
    std::cout << "OFFSET_UDP_DEST_PORT  = " << OFFSET_UDP_DEST_PORT << std::endl;
    std::cout << "OFFSET_UDP_LEN        = " << OFFSET_UDP_LEN << std::endl;
    std::cout << "OFFSET_UDP_CHECKSUM   = " << OFFSET_UDP_CHECKSUM << std::endl;
    std::cout << "OFFSET_CMD_ACT_ID     = " << OFFSET_CMD_ACT_ID << std::endl;
    std::cout << "OFFSET_CMD_TABLE_KEY  = " << OFFSET_CMD_TABLE_KEY << std::endl;
    std::cout << "OFFSET_PAYLOAD        = " << OFFSET_PAYLOAD << std::endl;

    hls::stream<ap_axiu<AXIS_DATA_WIDTH, 0, 0, 0> > in_strm("in_strm");
    hls::stream<ap_axiu<AXIS_DATA_WIDTH, 0, 0, 0> > out_strm("out_strm");
    hls::stream<ap_axiu<AXIS_DATA_WIDTH, 0, 0, 0> > d1_strm("dummy_strm");
    hls::stream<ap_axiu<AXIS_DATA_WIDTH, 0, 0, 0> > d2_strm("dummy_strm");

    std::cout << "-------------------- input ---------------------" << std::endl;
    std::vector<int> xfer;
    ap_uint<AXIS_DATA_WIDTH> last_dp;
    {
        int sz;
        int32_t p = 0; // number of input pkt
        ap_uint<AXIS_DATA_WIDTH>* dp = (ap_uint<AXIS_DATA_WIDTH>*)malloc(20000);
        ap_uint<AXIS_KEEP_WIDTH>* keep = (ap_uint<AXIS_KEEP_WIDTH>*)malloc(20000);

	
//    	sz = gen_pkt(ACT_ID_NOP, 0, DEFAULT_DEST_IP_PORT, 190, true, dp, keep);
//            print_pkt(dp, keep, sz, p++);
//            push_stream(in_strm, dp, keep, sz);
//            xfer.push_back(sz);
//    
//    	sz = gen_pkt(ACT_ID_NOP, 0, DEFAULT_DEST_IP_PORT, 6 + 64, true, dp, keep);
//            print_pkt(dp, keep, sz, p++);
//            push_stream(in_strm, dp, keep, sz);
//            xfer.push_back(sz);
//    
//    	sz = gen_pkt(ACT_ID_NOP, 0, DEFAULT_DEST_IP_PORT, 81 + 64, true, dp, keep);
//            print_pkt(dp, keep, sz, p++);
//            push_stream(in_strm, dp, keep, sz);
//            xfer.push_back(sz);
//    
//    	sz = gen_pkt(ACT_ID_NOP, 0, DEFAULT_DEST_IP_PORT, 97 + 64, true, dp, keep);
//            print_pkt(dp, keep, sz, p++);
//            push_stream(in_strm, dp, keep, sz);
//            xfer.push_back(sz);
//    
//    	sz = gen_pkt(ACT_ID_NOP, 0, DEFAULT_DEST_IP_PORT, 113 + 64, true, dp, keep);
//            print_pkt(dp, keep, sz, p++);
//            push_stream(in_strm, dp, keep, sz);
//            xfer.push_back(sz);

//            for(int i = 0; i < 64; i++){
//    	sz = gen_pkt(ACT_ID_NOP, 0, DEFAULT_DEST_IP_PORT, 6 + 64 + i, true, true,false,  dp, keep);
//            print_pkt(dp, keep, sz, p++);
//            push_stream(in_strm, dp, keep, sz);
//            xfer.push_back(sz);
//            }
            for(int i = 0; i < 64; i++){
    	sz = gen_pkt(ACT_ID_NOP, 0, DEFAULT_DEST_IP_PORT, 82 + i, true, true, false, dp, keep);
            print_pkt(dp, keep, sz, p++);
            push_stream(in_strm, dp, keep, sz);
            xfer.push_back(sz);
            }


    }

    // initializes table
    uint16_t table[256] = {0};
    for (int i = 0; i < 256; i++) {
        table[i] = i;
    }
    // initializes dest_ip_port
    uint16_t dest_ip_port[4] = {DEFAULT_DEST_IP_PORT};
    uint32_t* latch = (uint32_t*)malloc(16 * sizeof(uint32_t));

    pkt_fwd(table, dest_ip_port, latch, in_strm, out_strm);

    std::cout << "-------------------- output --------------------" << std::endl;
    int nerror = 0;
    // check latch
   // for (int i = 0; i < AXIS_DATA_WIDTH / 32; i++) {
   //     if (last_dp.range(31 + 32 * i, 32 * i) != latch[i]) {
   //         nerror = 1;
   //         std::cout << "ERROR: Latch doesn't match with the last input AXI stream element\n";
   //     }
   // }
    // check result
    for (unsigned p = 0; p < xfer.size(); ++p) {
        if (out_strm.empty()) {
            std::cout << "ERROR: Out stream empty! Expecting more!" << std::endl;
            break;
        }
        std::cout << "packet " << p << ":" << std::endl;
        ap_axiu<AXIS_DATA_WIDTH, 0, 0, 0> x;
        int n = 0;
        do {
            x = out_strm.read();
            ap_uint<AXIS_DATA_WIDTH> t = x.data;
            ap_uint<AXIS_KEEP_WIDTH> k = x.keep;
	    // validate checksum
	    ap_uint<160> ip_hdr;
	    if (n == 0) {
		ip_hdr = t.range(OFFSET_IP + LEN_IP_HEADER - 1, OFFSET_IP);
		std::cout << std::hex << "ip header:" << ip_hdr << std::dec << std::endl;
		ap_uint<16> checksum;
		checksum = t.range(OFFSET_IP_CHECKSUM + LEN_IP_CHECKSUM - 1, OFFSET_IP_CHECKSUM);
		std::cout << "checksum:" << std::hex << checksum << std::dec <<  std::endl;
		//if(validate_checksum(ip_hdr) == true)
		//	std::cout << "correct checksum" << std::endl;
		//else
		//	std::cout << "incorrect checksum" << std::endl;
	    }
            for (int n = 0; n < AXIS_DATA_WIDTH / 8; ++n) {
                unsigned u = t.range(7 + 8 * n, 8 * n).to_uint();
                std::cout << " " << std::hex << std::setw(2) << std::setfill('0') << u << std::dec;
            }
            std::cout << std::endl;
            for (int n = 0; n < AXIS_DATA_WIDTH / 8; ++n) {
                bool u = k[n];
                std::cout << "  " << std::hex << u << std::dec;
            }
            std::cout << "last: " << x.last << std::endl;
            std::cout << std::endl;
            n++;
        } while (!x.last);
        if (n != xfer[p]) {
             std::cout << "ERROR: packet " << p << " received " << n << " transfer(s), expects " << xfer[n] << std::endl;
        }
    }
    if (!out_strm.empty()) {
        std::cout << "ERROR: Out stream has left over data!" << std::endl;
    }
    std::cout << "------------------------------------------------" << std::endl;


    if (!nerror) {
        std::cout << "INFO: tests pass!" << std::endl;
    }
    return nerror;
}
