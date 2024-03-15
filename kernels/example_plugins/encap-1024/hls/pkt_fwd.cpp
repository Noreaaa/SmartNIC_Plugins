// SPDX-License-Identifier: Apache-2.0
// X-SPDX-Copyright-Text: (c) Copyright 2021 Xilinx, Inc.

#include <stdint.h>

#include "ap_int.h"
#include "ap_axi_sdata.h"
#include "hls_stream.h"

#include "general_def.hpp"
#include "mappings.hpp"

#if !defined(__SYNTHESIS__) && __SMARTNIC_PKT_FWD_DEBUG__ > 1
#include <iostream>
#endif

#define INSERT_LEN 400
#define INSERT_LEN_K 50
#define FIRST_UNSENT 288
#define FIRST_UNSENT_K 36
// 400 - 288
#define OFFSET_REMAIN 112
#define OFFSET_REMAIN_K 14

#define IP_HDR_LEN 160
#define IP_HDR_LEN_K 20
// defined #define LEN_ETHER_TYPE
#define TCP_PAYLOAD_OFFSET (496 + 160)%512
#define IP_V4    0x0800
#define ARP_TYPE 0x0806
#define TCP_TYPE 0x06
#define UDP_TYPE 0x11
#define OFFSET_IP_B OFFSET_IP/8
#define LEN_UDP 64
#define LEN_ETHER 14*8
#define LEN_IP 160

#if defined(__SMARTNIC_PKT_FWD_DEBUG__) && !defined(TEST_PKT_NUM)
#error "TEST_PKT_NUM must be defined to the number of packets pushed into inStrm by testbench in HLS test"
#endif

enum AnalyzeState { LoadHeader = 0, AnalyzeHeader, ReadRest };
enum SendState { Send1stHeader = 0, Send2ndHeader, SendPacket, SendOverflow };
#define ADD_1C(result, a, b)\
{\
    ap_uint<17> add_1c = (ap_uint<17>)(a) + (ap_uint<17>)(b);\
    result = (ap_uint<16>)((add_1c.range(15,0) + (ap_uint<16>)add_1c.range(16,16)));\
}
ap_uint<16> checksum_adjust(ap_uint<160> ip_hdr){
#pragma HLS pipeline II=1
    ap_uint<20> sum = 0;
    for (int i = 0; i < 10; i++){
#pragma HLS unroll
        if (i == 5)
            continue;
        ap_uint<20> tmp;
        tmp = sum + ip_hdr.range(16 * i + 15, 16 * i);
        sum = tmp;
    }
    ap_uint<4> carryout;
    for (int i = 0; i < 4; i++){
        carryout = sum.range(19,16);
        sum.range(19,16) = 0;
        sum += carryout;
    }
    return ~sum.range(15,0);
}

/**
 *
 * @brief Duplicates input AXI stream.
 *
 * @param inStrm input AXI stream.
 * @param dup1Strm output 1st duplicated stream.
 * @param dup2Strm output 2nd duplicated stream.
 * @param dup3Strm output 3rd duplicated stream.
 * @param keepStrm output keep stream for writePacket.
 *
 */
static void dupStrm(hls::stream<ap_axiu<AXIS_DATA_WIDTH, 0, 0, 0> >& inStrm,
                    hls::stream<ap_uint<AXIS_DATA_WIDTH + 1> >& dup2Strm,
                    hls::stream<ap_uint<AXIS_DATA_WIDTH + 1> >& dup3Strm,
                    hls::stream<ap_uint<AXIS_KEEP_WIDTH> >& keepStrm) {
#ifdef __SMARTNIC_PKT_FWD_DEBUG__
    int num_pkt = 0;
LOOP_DUP_STRM:
    while (num_pkt < TEST_PKT_NUM)
#else
LOOP_DUP_STRM:
    while (1)
#endif
    {
#pragma HLS pipeline II = 1
        ap_axiu<AXIS_DATA_WIDTH, 0, 0, 0> in;
        if (inStrm.read_nb(in)) {
            ap_uint<AXIS_DATA_WIDTH + 1> tmp;
            tmp.range(AXIS_DATA_WIDTH, 1) = in.data;
            bool last = in.last;
            tmp[0] = last;
            ap_uint<AXIS_KEEP_WIDTH> keep = in.keep;
            dup2Strm.write(tmp);
            dup3Strm.write(tmp);
            keepStrm.write(keep);
#ifdef __SMARTNIC_PKT_FWD_DEBUG__
            num_pkt += in.last;
#endif
        }
    }
}



/**
 * @brief Get an unsigned value from a long word with multi-bytes in network-order.
 *
 * @tparam WV value width in bits, must be multiple of 8 if greater than 8.
 * @tparam O offset.
 * @tparam WI input word width in bits.
 *
 * @param word input word.
 *
 * @return the unsigned value.
 */
template <int O, int WV, int WI>
ap_uint<WV> getUnsigned(ap_uint<WI>& word) {
#if __cplusplus >= 201103L
    static_assert(WV < 8 || WV % 8 == 0, "Unsigned width is not multiple of 8");
    static_assert(WV + O <= WI, "Unsigned data not fully in range");
#endif
    ap_uint<WV> r;
    if (WV < 8) {
        r = word.range(O + WV - 1, O);
    } else {
        for (int i = 0; i < WV / 8; ++i) {
#pragma HLS unroll
            r.range(8 * i + 7, 8 * i) = word.range(O + WV - 1 - 8 * i, O + WV - 8 - 8 * i);
        }
    }
    return r;
}

/**
 * @brief Set an unsigned value in a long word with multi-bytes in network-order.
 *
 * @tparam O offset.
 * @tparam WV valud width in bits, must be multiple of 8.
 * @tparam WI input word width in bits.
 *
 * @param word word to be modified.
 * @param value value to be set.
 */
template <int O, int WI, int WV>
void setUnsigned(ap_uint<WI>& word, const ap_uint<WV>& value) {
#if __cplusplus >= 201103L
    static_assert(WV % 8 == 0, "Unsigned width is not multiple of 8");
    static_assert(WV + O <= WI, "Unsigned data not fully in range");
#endif
    for (int i = 0; i < WV / 8; ++i) {
#pragma HLS unroll
        word.range(O + WV - 1 - 8 * i, O + WV - 8 - 8 * i) = value.range(8 * i + 7, 8 * i);
    }
}

/**
 *
 * @brief Emits packet according to the control information given in ctrlStrm.
 *
 * @param inStrm input stream.
 * @param keepStrm keep stream from input AXI stream.
 * @param ctrlStrm input control information stream,
 *        bit[19:4] table-key, bit[3] overflow, bit[2] insert, bit[1] modify, bit[0] send.
 * @param outStrm output AXI stream.
 */
static void writePacket(hls::stream<ap_uint<AXIS_DATA_WIDTH + 1> >& inStrm,
                        hls::stream<ap_uint<AXIS_KEEP_WIDTH> >& keepStrm,
                        hls::stream<ap_axiu<AXIS_DATA_WIDTH, 0, 0, 0> >& outStrm) {
    bool last;
    bool exit;
    bool send;
    bool insertudp, inserttcp;
    bool transferOverflow;
    // if ACT_ID_INSERT_FROM_TABLE happens and (total_len % AXIS_DATA_WIDTH / 8) equals to 0 or (AXIS_DATA_WIDTH / 8
    // -
    // 1),
    // the packet overflows to a new transfer, then the residual bytes should be emitted without reading in new
    // packet.
    bool readEnable;
    SendState currState;
    SendState nextState;
    ap_uint<AXIS_KEEP_WIDTH> keep;
    ap_uint<AXIS_KEEP_WIDTH + 50> keepReg;
    // additional 16 bit for ACT_ID_INSERT_FROM_TABLE
    ap_uint<AXIS_DATA_WIDTH + 400> workReg;
#ifdef __SMARTNIC_PKT_FWD_DEBUG__
    int num_pkt = 0;
    secure_encapsulation_1024 mappings;
    mappings.init_table();
    while (num_pkt < TEST_PKT_NUM)
#else
    while (1)
#endif
    {
#pragma HLS loop_flatten off
#pragma HLS pipeline off
        send = true;
        insertudp = false;
        inserttcp = false;
        transferOverflow = 0;
        exit = false;
        currState = Send1stHeader;
        workReg = 0;
        keepReg = 0;
        readEnable = true;

    PACKET_EMIT:
        while (!exit) {
#pragma HLS pipeline II = 1
            if (readEnable) {
                ap_uint<AXIS_DATA_WIDTH + 1> in = inStrm.read();
                workReg.range(AXIS_DATA_WIDTH - 1, 0) = in.range(AXIS_DATA_WIDTH, 1);
                keep = keepStrm.read();
                // let keep follow with the data bytes
                keepReg.range(AXIS_KEEP_WIDTH - 1, 0) = keep;
                last = in.range(0, 0);
            }
            switch (currState) {
                case Send1stHeader:

                    // parsing ethernet header
                    if (getUnsigned<OFFSET_ETHER_TYPE, LEN_ETHER_TYPE>(workReg) == MATCH_ETHER_TYPE){
                        // check ip payload type
                        // dont encapsulate udp packet
                        if (getUnsigned<OFFSET_IP_PROTOCOL, LEN_IP_PROTOCOL>(workReg) == UDP_TYPE)
                            insertudp = false;
                        if (getUnsigned<OFFSET_IP_PROTOCOL, LEN_IP_PROTOCOL>(workReg) == TCP_TYPE)
                            inserttcp = true;
                    }
                    if (insertudp) {
                        // updates length information
                        // metadata is little-endian
                        workReg.range(OFFSET_META_CH_LEN + LEN_META_CH_LEN - 1, OFFSET_META_CH_LEN) =
                            workReg.range(OFFSET_META_CH_LEN + LEN_META_CH_LEN - 1, OFFSET_META_CH_LEN) + 50;
                        // network header is big-endian
                        auto ipLen = getUnsigned<OFFSET_IP_TOTAL_LEN, LEN_IP_TOTAL_LEN>(workReg);
                        // check for overflow 
                        // (ip_len + meta_data + 63)/ 512 
                        // 224 bit = 28 byte 
                        int num_tx_pre = (ipLen + OFFSET_IP_B + 63) / AXIS_KEEP_WIDTH;
                        ipLen += 50;
                        int num_tx_post = (ipLen + OFFSET_IP_B + 63) / AXIS_KEEP_WIDTH;
#if !defined(__SYNTHESIS__) && __SMARTNIC_PKT_FWD_DEBUG__ > 1
                        std::cout << "number of transfers pre" << num_tx_pre << std::endl;
                        std::cout << "ip length updated:" << ipLen << std::endl;
                        std::cout << "number of transfers post" << num_tx_post << std::endl;
#endif
                        if (num_tx_post > num_tx_pre) {
                            transferOverflow = true;
                        }
                        // reserved buffer to store 288 bit
                        // workReg
                        // ------------------------------------------------------------------
                        // | 224 |  inserted  288      |  original 288       |    112(0)     |
                        // ------------------------------------------------------------------
                        
                        workReg.range(511 + FIRST_UNSENT, 512)  = workReg.range(511, LEN_PACKET_META);
                        keepReg.range(63 + FIRST_UNSENT_K, 64) = 0xfffffffff;
                        // a dummy insertion to make them equvalent to original header
                        ap_uint<112> inserted_eth = workReg.range(OFFSET_IP - 1, OFFSET_ETHER);
                        ap_uint<160> inserted_IP = workReg.range(OFFSET_UDP - 1, OFFSET_IP);
                        ap_uint<16> inserted_udp_16 = workReg.range(511, OFFSET_UDP);
                        workReg.range(OFFSET_IP - 1, OFFSET_ETHER) = inserted_eth;
                        workReg.range(OFFSET_UDP - 1, OFFSET_IP) = inserted_IP;
                        workReg.range(511, OFFSET_UDP) = inserted_udp_16;
                        setUnsigned<OFFSET_IP_TOTAL_LEN>(workReg, ipLen);
                    }
                    if (inserttcp){
                        workReg.range(OFFSET_META_CH_LEN + LEN_META_CH_LEN - 1, OFFSET_META_CH_LEN) =
                            workReg.range(OFFSET_META_CH_LEN + LEN_META_CH_LEN - 1, OFFSET_META_CH_LEN) + 50;
                        auto ipLen = getUnsigned<OFFSET_IP_TOTAL_LEN, LEN_IP_TOTAL_LEN>(workReg);

                        int num_tx_pre = (ipLen + OFFSET_IP_B + 63) / AXIS_KEEP_WIDTH;
                        ipLen += 50;
                        int num_tx_post = (ipLen + OFFSET_IP_B + 63) / AXIS_KEEP_WIDTH;
#if !defined(__SYNTHESIS__) && __SMARTNIC_PKT_FWD_DEBUG__ > 1
                        std::cout << "number of transfers pre" << num_tx_pre << std::endl;
                        std::cout << "ip length updated:" << ipLen << std::endl;
                        std::cout << "number of transfers post" << num_tx_post << std::endl;
#endif
                        if (num_tx_post > num_tx_pre) {
                            transferOverflow = true;
                        }
                        ap_uint<112> inserted_eth = workReg.range(OFFSET_IP - 1, OFFSET_ETHER);
                        ap_uint<160> inserted_IP = workReg.range(OFFSET_UDP - 1, OFFSET_IP);
                        
                        ap_uint<32> ip_src_addr_c = inserted_IP.range(OFFSET_IP_SRC_ADDR + LEN_IP_ADDR - 1, OFFSET_IP_SRC_ADDR);
                        ap_uint<32> ip_dst_addr_c = inserted_IP.range(OFFSET_IP_DST_ADDR + LEN_IP_ADDR - 1, OFFSET_IP_DST_ADDR);
                        // instantiate mapping tables 


                        ap_uint<32> ip_src_addr_v;
                        ap_uint<32> ip_dst_addr_v;
                        // fill the mapping table, for testing dummy feeding
                        //mappings.key_value_set_src(ip_src_addr_c, ip_src_addr_c);
                        //mappings.key_value_set_dst(ip_dst_addr_c, ip_dst_addr_c);
                        // inference from mapping table, for testing dummy inferencing
                        mappings.key_value_get_src(ip_src_addr_c, ip_src_addr_v);
                        mappings.key_value_get_dst(ip_dst_addr_c, ip_dst_addr_v);

                        
                        inserted_IP.range(OFFSET_IP_SRC_ADDR + LEN_IP_ADDR - 1, OFFSET_IP_SRC_ADDR) = ip_src_addr_v;
                        inserted_IP.range(OFFSET_IP_DST_ADDR + LEN_IP_ADDR - 1, OFFSET_IP_DST_ADDR) = ip_dst_addr_v;

                        workReg.range(112 + 511, 512) = inserted_eth;
                        workReg.range(160 + 112 + 511, 112 + 512) = inserted_IP;
                        keepReg.range(34 + 63, 64) = 0x7FFFFFFFFF;
                        setUnsigned<OFFSET_IP_TOTAL_LEN>(workReg, ipLen);
                    }

                    exit = false;
                    nextState = Send2ndHeader;

                    break;
                case Send2ndHeader:
                    if (insertudp) {
                        // reserved buffer to store 112 bit
                        // workReg
                        // ------------------------------------------------------------------
                        // | 112 |     400             |     old 288        |    112(0)     |
                        // ------------------------------------------------------------------
                        //
                        workReg.range(AXIS_DATA_WIDTH + INSERT_LEN - 1, AXIS_DATA_WIDTH + FIRST_UNSENT) = 
                         workReg.range(OFFSET_REMAIN - 1, 0);
                        keepReg.range(AXIS_KEEP_WIDTH + INSERT_LEN_K - 1, AXIS_KEEP_WIDTH + FIRST_UNSENT_K) = 
                         keepReg.range(OFFSET_REMAIN_K - 1,0);

                        ap_uint<400> unsent = workReg.range(AXIS_DATA_WIDTH - 1, OFFSET_REMAIN);
                        ap_uint<50> unsentk = keepReg.range(AXIS_KEEP_WIDTH - 1, OFFSET_REMAIN_K);

                        workReg.range(AXIS_DATA_WIDTH - 1, OFFSET_REMAIN) = 
                         workReg.range(AXIS_DATA_WIDTH + INSERT_LEN - 1, AXIS_DATA_WIDTH);
                        keepReg.range(AXIS_KEEP_WIDTH - 1, OFFSET_REMAIN_K) = 
                         keepReg.range(AXIS_KEEP_WIDTH + INSERT_LEN_K - 1, AXIS_KEEP_WIDTH);

                        workReg.range(AXIS_DATA_WIDTH + INSERT_LEN - 1, AXIS_DATA_WIDTH) = unsent;
                        keepReg.range(AXIS_KEEP_WIDTH + INSERT_LEN_K - 1, AXIS_KEEP_WIDTH) = unsentk;
                        // workReg
                        // ------------------------------------------------------------------
                        // | 112 |     400             |     old 288        |   old  112    |
                        // ------------------------------------------------------------------
                        //

                        ap_uint<14> ones = 0x3fff;
                        keepReg.range(OFFSET_REMAIN_K - 1, 0) = ones;
                        auto udpLen = getUnsigned<OFFSET_UDP_LEN, LEN_UDP_LEN>(workReg);
                        udpLen += 50;
                        setUnsigned<OFFSET_UDP_LEN>(workReg, udpLen);

                        ap_uint<48> inserted_udp_leftover = workReg.range(OFFSET_CMD - 1, 0);
                        workReg.range(OFFSET_CMD - 1, 0) = inserted_udp_leftover;

                        ap_uint<64> fake_vxlan = 0xdeadbeefdeadbeef;
                        setUnsigned<OFFSET_CMD>(workReg, fake_vxlan);
                    } 
                    if(inserttcp){
                        // 512 - 144 = 368
                        ap_uint<368> unsent_368= workReg.range(511, 144);
                        ap_uint<46> unsent_368_k = keepReg.range(63, 18);
                        //---------------------------------------
                        //|  144 |    368     | 272  |  128    |
                        //---------------------------------------
                        ap_uint<64> fake_vxlan = 0xdeadbeefdeadbeef;
                        ap_uint<64> fake_udp = 0x600d600d600d600d;


                        //shift forward
                        workReg.range(144 + 272 - 1, 144) = workReg.range(511 + 272, 512);
                        keepReg.range(18 + 34 - 1, 18) = keepReg.range(63 + 34, 64);

                        //insert fake vxlan and fake udp
                        setUnsigned<144+272>(workReg, fake_udp);
                        setUnsigned<64+144+272>(workReg, fake_vxlan);
                        keepReg.range(16 + 18 + 34 - 1, 18 + 34) = 0xffff;

                        workReg.range(911, 912 - 368) = unsent_368;
                        keepReg.range(113, 114 - 46) = unsent_368_k;

                    }
                    if (last) {
                        if (transferOverflow) {
                            exit = false;
                            readEnable = false;
                            nextState = SendOverflow;
                        } else {
                            exit = true;
#ifdef __SMARTNIC_PKT_FWD_DEBUG__
                            num_pkt++;
#endif
                        }
                    } else {
                        nextState = SendPacket;
                    }
                    break;
                case SendPacket:
                    // shift payloads for ACT_ID_INSERT_FROM_TABLE
                    if (insertudp || inserttcp) {
                        // ---------------------------------
                        // |     new 512    |  old  400    |
                        // ---------------------------------
                        ap_uint<400> unsentData = workReg.range(AXIS_DATA_WIDTH + 399, AXIS_DATA_WIDTH);
                        ap_uint<50> unsentKeep = keepReg.range(AXIS_KEEP_WIDTH + 49, AXIS_KEEP_WIDTH);
                        workReg = workReg << 400;
                        keepReg = keepReg << 50;
                        workReg.range(399, 0) = unsentData;
                        keepReg.range(49, 0) = unsentKeep;
                    }
                    if (last) {
                        if (transferOverflow) {
                            exit = false;
                            readEnable = false;
                            nextState = SendOverflow;
                        } else {
                            exit = true;
#ifdef __SMARTNIC_PKT_FWD_DEBUG__
                            num_pkt++;
#endif
                        }
                    }
                    break;
                case SendOverflow:
                    // set the rest bytes of checksum in last packet to zero
                    if (insertudp || inserttcp) {
                    
                    ap_uint<400> tempData = workReg.range(AXIS_DATA_WIDTH + 399, AXIS_DATA_WIDTH);
                    ap_uint<50> tempKeep = keepReg.range(AXIS_KEEP_WIDTH + 49, AXIS_KEEP_WIDTH);
                    workReg = 0;
                    keepReg = 0;
                    workReg.range(399, 0) = tempData;
                    keepReg.range(49, 0) = tempKeep;
                    }
                    exit = true;
#ifdef __SMARTNIC_PKT_FWD_DEBUG__
                    num_pkt++;
#endif
                    break;
                // in exception, reset the state machine
                default:
                    nextState = Send1stHeader;
            }
            if (send) {
                ap_axiu<AXIS_DATA_WIDTH, 0, 0, 0> out;
                out.data = workReg.range(AXIS_DATA_WIDTH - 1, 0);
                if (!transferOverflow) {
                    out.last = last;
                } else {
                    out.last = (currState == SendOverflow);
                }
                out.keep = keepReg.range(AXIS_KEEP_WIDTH - 1, 0);
                outStrm.write(out);
            }
            // update state
            currState = nextState;
        }
    }
}

/**
 *
 * @brief Latching the last AXI element.
 *
 * @param inStrm input AXI stream.
 * @param latch register array.
 *
 */
void storeLast(hls::stream<ap_uint<AXIS_DATA_WIDTH + 1> >& inStrm, uint32_t latch[16]) {
#ifdef __SMARTNIC_PKT_FWD_DEBUG__
    int num_pkt = 0;
    while (num_pkt < TEST_PKT_NUM)
#else
    while (1)
#endif
    {
#pragma HLS pipeline II = 1
        ap_uint<AXIS_DATA_WIDTH + 1> in;
        if (inStrm.read_nb(in)) {
            for (int i = 0; i < AXIS_DATA_WIDTH / 32; i++) {
#pragma HLS unroll
                latch[i] = in.range(32 * i + 32, 32 * i + 1);
            }
            bool last = in[0];
#ifdef __SMARTNIC_PKT_FWD_DEBUG__
            num_pkt += last;
#endif
        }
    }
}
/**
 *
 * @brief Implementation of packet forward HLS module.
 *
 * @param table input table-keys.
 * @param udpDestPort input UDP destination port.
 * @param latch register array for latching the last AXI element.
 * @param inStrm input AXI stream.
 * @param outStrm output AXI stream.
 *
 */
extern "C" void pkt_fwd(uint16_t table[256],
                        // XXX: for HLS to create writable reg in AXI-MM, udpDestPort must be an array.
                        uint16_t udpDestPort[4],
                        uint32_t latch[16],
                        hls::stream<ap_axiu<AXIS_DATA_WIDTH, 0, 0, 0> >& inStrm,
                        hls::stream<ap_axiu<AXIS_DATA_WIDTH, 0, 0, 0> >& outStrm) {
#pragma HLS interface s_axilite port = table bundle = control
#pragma HLS interface ap_memory port = table
#pragma HLS interface s_axilite port = udpDestPort bundle = control
#pragma HLS interface ap_memory port = udpDestPort
#pragma HLS interface s_axilite port = latch bundle = control
#pragma HLS interface ap_memory port = latch
#pragma HLS interface axis port = inStrm
#pragma HLS interface axis port = outStrm


#pragma HLS array_partition variable = latch complete
#ifndef __SMARTNIC_PKT_FWD_DEBUG__
// infinite loop on stream, no AP control
#pragma HLS interface ap_ctrl_none port = return
#endif

#pragma HLS dataflow

    hls::stream<ap_uint<AXIS_DATA_WIDTH + 1> > dup3Strm("dup3Strm");
#pragma HLS stream variable = dup3Strm depth = 32
#pragma HLS resource variable = dup3Strm core = FIFO_SRL
    hls::stream<ap_uint<AXIS_DATA_WIDTH + 1> > dup2Strm("dup2Strm");
#pragma HLS stream variable = dup2Strm depth = 32
#pragma HLS resource variable = dup2Strm core = FIFO_SRL
    hls::stream<ap_uint<AXIS_KEEP_WIDTH> > keepStrm("keepStrm");
#pragma HLS stream variable = keepStrm depth = 32
#pragma HLS resource variable = keepStrm core = FIFO_SRL

    dupStrm(inStrm, dup2Strm, dup3Strm, keepStrm);
    writePacket(dup2Strm, keepStrm, outStrm);
    storeLast(dup3Strm, latch);
}
