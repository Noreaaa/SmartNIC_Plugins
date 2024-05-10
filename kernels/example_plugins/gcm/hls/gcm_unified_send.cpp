// SPDX-License-Identifier: Apache-2.0
// X-SPDX-Copyright-Text: (c) Copyright 2021 Xilinx, Inc.

#include <stdint.h>

#include "ap_int.h"
#include "ap_axi_sdata.h"
#include "hls_stream.h"
//#include "cam.h"

#include "general_def.hpp"
#include "aes.hpp"
#include "authenticate.hpp"

#if !defined(__SYNTHESIS__) && __SMARTNIC_PKT_FWD_DEBUG__ > 1
#include <iostream>
#endif

#if defined(__SMARTNIC_PKT_FWD_DEBUG__) && !defined(TEST_PKT_NUM)
#error "TEST_PKT_NUM must be defined to the number of packets pushed into inStrm by testbench in HLS test"
#endif


#define ROUND 10
//define the number of processing elements
const int NUM_UNITS = 2;

enum AnalyzeState { LoadHeader = 0, AnalyzeHeader, ReadRest };


/**
 * @brief round robin the PE which is the ctr unit
 * 
 * @param number number of the PEs to round robin
 * @param inStrm input AXI stream
 * @param outStrm output AXI stream 
*/
// static void round_robin_PE(int number, 
// hls::stream<ap_uint<AXIS_DATA_WIDTH + 1> >& inStrm,
// hls::stream<ap_uint<AXIS_DATA_WIDTH + 1> >& outStrm) {
//     // first to analyze the header check if it is a new packet or not
//     // then round robin the PE

//     bool last = false; 
//     int curr_PE = 0;
//     AnalyzeState currState = LoadHeader;
//     AnalyzeState nextState;
//     ap_uint<AXIS_DATA_WIDTH> currReg;
//     ap_uint<AXIS_DATA_WIDTH> prevReg;
    
//     while (1)
//     {
// #pragma HLS pipeline II = 1
//         ap_uint<AXIS_DATA_WIDTH + 1> in;
//         if (inStrm.read_nb(in)) {
//             currReg = in.range(AXIS_DATA_WIDTH, 1);
//             last = in[0];
//             switch (currState) {
//                 case LoadHeader:
//                     nextState = AnalyzeHeader;
//                     break;
//                 case AnalyzeHeader:
//                     if (last) {
//                         nextState = LoadHeader;
//                     } else {
//                         nextState = ReadRest;
//                     }
//                     break;
//                 case ReadRest:
//                     if (last) {
//                         nextState = LoadHeader;
//                     } else {
//                         nextState = ReadRest;
//                     }
//                     break;
//             }
            
//             for (int i = 0; i < number; i++){
//                 // round robin the PE
//                 stream_CTR(inStrm)
//             }
//         }
//     }
// }


/**
 *
 * @brief Duplicates input AXI stream.
 *
 * @param inStrm input AXI stream.
 * @param dup1Strm output 1st duplicated stream.
 * @param dup2Strm output 2nd duplicated stream.
 * @param keepStrm output keep stream for writePacket.
 *
 */
static void dupStrm(hls::stream<ap_axiu<AXIS_DATA_WIDTH, 0, 0, 0> >& inStrm,
                    hls::stream<ap_uint<AXIS_DATA_WIDTH + 1> >& dataStrm,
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
            dataStrm.write(tmp);
            keepStrm.write(keep);
#ifdef __SMARTNIC_PKT_FWD_DEBUG__
            num_pkt += in.last;
#endif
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
 * @brief Reset config registers.
 */
void resetReg(volatile uint16_t table[256], volatile uint16_t udpDestPort[4]) {
RESET_REG:
    for (int i = 0; i < 256; ++i) {
#pragma HLS pipeline II = 1
        table[i] = 0;
    }
    udpDestPort[0] = DEFAULT_DEST_IP_PORT;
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
 * @brief Analyzes frame header and gives control information correspondingly.
 *
 * @param table input table-keys.
 * @param udpDestPort input UDP destination port.
 * @param inStrm input frame stream.
 * @param ctrlStrm output control information stream,  bit[19:4] table-key, bit[3] overflow, bit[2] insert, bit[1]
 * modify, bit[0] send.
 *
 */
// static void analyzeHeader(hls::stream<ap_uint<AXIS_DATA_WIDTH + 1> >& inStrm,
//                           hls::stream<ap_uint<20> >& ctrlStrm) {
// #if __cplusplus >= 201103L
//     static_assert(AXIS_DATA_WIDTH == 512, "analyzeHeader assumes AXI width is 512bit");
// #endif
//     bool last = false;
//     AnalyzeState currState = LoadHeader;
//     AnalyzeState nextState;
//     // registers for buffering header
//     ap_uint<AXIS_DATA_WIDTH> currReg;
//     ap_uint<AXIS_DATA_WIDTH> prevReg;
//     bool send;
//     ap_uint<LEN_META_CH_LEN> residualByte;
//     ap_uint<20> ctrl;
//     uint8_t actID, tableKey;
// #ifdef __SMARTNIC_PKT_FWD_DEBUG__
//     int num_pkt = 0;
// LOOP_ANALYZE_HEADER:
//     while (num_pkt < TEST_PKT_NUM)
// #else
// LOOP_ANALYZE_HEADER:
//     while (1)
// #endif
//     {
// #pragma HLS pipeline II = 1
//         ap_uint<AXIS_DATA_WIDTH + 1> in;
//         if (inStrm.read_nb(in)) {
//             currReg = in.range(AXIS_DATA_WIDTH, 1);
//             last = in[0];
//             switch (currState) {
//                 case LoadHeader:
//                     nextState = AnalyzeHeader;
//                     // reset internal state flags
//                     send = false;
//                     break;
//                 case AnalyzeHeader:
//                     // restart loading header if last
//                     if (last) {
//                         nextState = LoadHeader;
// #ifdef __SMARTNIC_PKT_FWD_DEBUG__
//                         num_pkt++;
// #endif
//                     } else {
//                         nextState = ReadRest;
//                     }
// // valid packet?
// #if !defined(__SYNTHESIS__) && __SMARTNIC_PKT_FWD_DEBUG__ > 1
//                     std::cout << "\nEther type = " << std::hex
//                               << getUnsigned<OFFSET_ETHER_TYPE, LEN_ETHER_TYPE>(prevReg) << std::dec << std::endl;
//                     std::cout << "IP version = " << getUnsigned<OFFSET_IP_VERSION, LEN_IP_VERSION>(prevReg)
//                               << std::endl;
//                     std::cout << "IP header length = " << getUnsigned<OFFSET_IP_HEADER_LEN, LEN_IP_HEADER_LEN>(prevReg)
//                               << std::endl;
//                     std::cout << "IP protocol = " << getUnsigned<OFFSET_IP_PROTOCOL, LEN_IP_PROTOCOL>(prevReg)
//                               << std::endl;
//                     std::cout << "UDP destination port = " << std::hex
//                               << getUnsigned<OFFSET_UDP_DEST_PORT, LEN_UDP_DEST_PORT>(currReg) << std::dec << std::endl;
// #endif
//                     if (getUnsigned<OFFSET_ETHER_TYPE, LEN_ETHER_TYPE>(prevReg) == MATCH_ETHER_TYPE &&
//                         getUnsigned<OFFSET_IP_VERSION, LEN_IP_VERSION>(prevReg) == MATCH_IP_VERSION &&
//                         getUnsigned<OFFSET_IP_HEADER_LEN, LEN_IP_HEADER_LEN>(prevReg) == MATCH_IP_HEADER_LEN &&
//                         getUnsigned<OFFSET_IP_PROTOCOL, LEN_IP_PROTOCOL>(prevReg) == MATCH_IP_PROTOCOL &&
//                         getUnsigned<OFFSET_UDP_DEST_PORT, LEN_UDP_DEST_PORT>(currReg) == udpDestPort[0]) {
// #if !defined(__SYNTHESIS__) && __SMARTNIC_PKT_FWD_DEBUG__ > 1
//                         std::cout << ">>> Action ID = " << actID << std::endl;
//                         std::cout << ">>> Table Key = " << tableKey << std::endl;
// #endif
//                         send = true;
//                     } else {
//                         send = true;
//                     }
// #if !defined(__SYNTHESIS__) && __SMARTNIC_PKT_FWD_DEBUG__ > 1
//                     std::cout << "send: " << send << "\nmodify: " << modify << "\ninsert: " << insert
//                               << "\noverflow: " << transferOverflow << std::endl;
// #endif
//                     ctrl[0] = send;
//                     ctrl.range(19, 1) = table[tableKey];
//                     ctrlStrm.write(ctrl);
//                     break;
//                 case ReadRest:
//                     if (last) {
//                         nextState = LoadHeader;
// #ifdef __SMARTNIC_PKT_FWD_DEBUG__
//                         num_pkt++;
// #endif
//                     }
//                     break;
//                 // in exception, reset the state machine
//                 default:
//                     nextState = LoadHeader;
//             }
//             // shift working registers
//             prevReg = currReg;
//             // update state
//             currState = nextState;
//         }
//     }
// }
#define ADD_1C(result, a, b)\
{\
	ap_uint<17> add_1c = (ap_uint<17>)(a) + (ap_uint<17>)(b);\
	result = (ap_uint<16>)((add_1c.range(15,0) + (ap_uint<16>)add_1c.range(16,16)));\
}
/*
 * @brief Imlementation of CHECKSUM update algorithm 
 * adapted from tools.ietf.org/html/rfc1624
 */
void checksum_adjust(ap_uint<16> orig_ipv4_len_in, ap_uint<16> new_ipv4_len_in, ap_uint<16> orig_ipv4_csum_in,
		ap_uint<16> new_ipv4_csum_out){

	ap_uint<16> orig_ipv4_sum1;
	ap_uint<16> new_ipv4_sum1;
	ap_uint<16> ipv4_csum_update1;
	ap_uint<16> ipv4_csum_update2;

#pragma HLS pipeline II = 1
	orig_ipv4_sum1 = orig_ipv4_len_in;
        new_ipv4_sum1 = new_ipv4_len_in;
        // Incremental update
        ADD_1C(ipv4_csum_update1, ~orig_ipv4_sum1, new_ipv4_sum1);
        ADD_1C(ipv4_csum_update2, ~orig_ipv4_csum_in, ipv4_csum_update1);
        new_ipv4_csum_out = ~ipv4_csum_update2;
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
static void stream_128_CTR(hls::stream<ap_uint<AXIS_DATA_WIDTH + 1> >& inStrm,
                        hls::stream<ap_uint<AXIS_KEEP_WIDTH> >& keepStrm,
                        hls::stream<ap_axiu<AXIS_DATA_WIDTH, 0, 0, 0> >& outStrm) {
    bool last;
    bool exit;
    bool send;
    // test key
    ap_uint<8> keyArr[16] = {0x00, 0x01, 0x02, 0x03, 0x04, 0x05, 0x06, 0x07,
                             0x08, 0x09, 0x0a, 0x0b, 0x0c, 0x0d, 0x0e, 0x0f};


    ap_uint<128>* key = (ap_uint<128>*)keyArr;
    // if ACT_ID_INSERT_FROM_TABLE happens and (total_len % AXIS_DATA_WIDTH / 8) equals to 0 or (AXIS_DATA_WIDTH / 8
    // -
    // 1),
    // the packet overflows to a new transfer, then the residual bytes should be emitted without reading in new
    // packet.
    bool readEnable;
    // additional 16 bit for ACT_ID_INSERT_FROM_TABLE
    ap_uint<AXIS_DATA_WIDTH> workReg;
    ap_uint<AXIS_DATA_WIDTH> writeReg;
    ap_uint<128> prev_AAD; 
    ap_uint<128> zero_block = 0; 


    xf::security::aesEnc<128> cipher_0;	
    authenticate<128, 128> authenticator;
    ap_uint<128> hashsubkey; 
    cipher_0.updateKey(*key);
    cipher_0.process(zero_block, *key, hashsubkey);
    int num_strm;
#ifdef __SMARTNIC_PKT_FWD_DEBUG__
    ap_uint<128> num_pkt = 0;
    while (num_pkt < TEST_PKT_NUM)
#else
    while (1)
#endif
    {
#pragma HLS loop_flatten off
#pragma HLS pipeline off
        ap_uint<128> Vi_1 = 1234;
        ap_uint<32> one = 1;
        ap_uint<128> j_0 =  (Vi_1, one);
        ap_uint<128> counter_block = j_0 - 3; 
        ap_uint<128> ghash_out; 
        ap_uint<128> in_save;
        ap_uint<8> in_save_length;
        ap_uint<8> new_in_save_length; 
        ap_uint<8> aadl; // length of aad in 2nd stream
        ap_uint<128> curr_in_block; // 128-bit portion of input that is currently being processed
        exit = false;
        workReg = 0;
        readEnable = true;
	    num_strm = 0;
	    ap_axiu<AXIS_DATA_WIDTH, 0, 0, 0> out;
	    ap_uint<16> ip_totall;
        ap_uint<16> last_tx_offset;
        int last_cipher;
PACKET_EMIT:
        while (!exit) {
//#pragma HLS pipeline II = 1
        	ap_uint<128> in_0;
        	ap_uint<128> out_0;
        	ap_uint<128> enc_0;
    		ap_uint<AXIS_KEEP_WIDTH> keep;
    		ap_uint<AXIS_KEEP_WIDTH> keepReg;
            ap_uint<128> ghash_in; 
            int i = 0;
            bool stall = false;
		    // read enable 
    		if (readEnable) {
	            ap_uint<AXIS_DATA_WIDTH + 1> in = inStrm.read();
            	workReg.range(AXIS_DATA_WIDTH - 1, 0) = in.range(AXIS_DATA_WIDTH, 1);
		        keep = keepStrm.read();
                // let keep follow with the data bytes
			    keepReg.range(AXIS_KEEP_WIDTH - 1, 0) = keep;
			    last = in.range(0, 0);
			    ++num_strm;
                Vi_1 = Vi_1 + 4;
                counter_block = counter_block + 4; 
           	}
		    while (i < 4){
#pragma HLS pipelin II = 1
                in_0 = workReg.range(i*128 + 127, i*128);
                if (num_strm == 1){
                    ip_totall = getUnsigned<OFFSET_IP_TOTAL_LEN, LEN_IP_TOTAL_LEN>(workReg);
                    last_tx_offset =  (ip_totall*8 + OFFSET_IP)%512;
                    if (last_tx_offset <= 128 && last_tx_offset > 0){
                        last_cipher = 0;
                    }
                    else if (last_tx_offset <= 256 && last_tx_offset > 0){
                        last_cipher = 1;
                        last_tx_offset -= 128;
                    }
                    else if (last_tx_offset <= 384 && last_tx_offset > 0){
                        last_cipher = 2;
                        last_tx_offset -= 256;
                    }
                    else if (last_tx_offset <= 512 && last_tx_offset > 0){
                        last_cipher = 3;
                        last_tx_offset -= 384;
                    }
                    else{
                        last_cipher = 3;
                        last_tx_offset = 128;
                    }
                    out_0 = in_0;
                    if (i == 0){
                        authenticator.ghash_round1(in_0.range(127,0), hashsubkey, ghash_out);
                    }
                    else{
                        authenticator.ghash_partial_128(in_0.range(255 + i*128, 128 + i*128), ghash_out, hashsubkey, ghash_out);
                    }
                    i++;
                }
                if (num_strm == 2){
                    if (!last){
                        if(i == 0){
                            // cipher_0.process(Vi_1, *key, enc_0);
                            // out_0 = in_0 ^ enc_0;
                            // what to set output to? need cipher text next iteration, not this one

                            // | udp header | payload |
                            // 0          offset
                            out_0.range(OFFSET_PAYLOAD - 1, 0) = in_0.range(OFFSET_PAYLOAD - 1, 0);
                            // 0 | header | payload | 127

                            aadl = OFFSET_PAYLOAD - 1; 
            
                            // ghash: AAD padded with 0
                            ghash_in = 0; 
                            ghash_in.range(OFFSET_PAYLOAD -1, 0) = in_0.range(OFFSET_PAYLOAD - 1, 0);
                            authenticator.ghash_partial_128(ghash_in, ghash_out, hashsubkey, ghash_out);
                            
                        } 
                        else if(i == 3){
                            curr_in_block = workReg.range(aadl + 383, aadl + 256);
                            cipher_0.process(counter_block + i, *key, enc_0);
                            out_0 = curr_in_block ^ enc_0;
                            authenticator.ghash_partial_128(curr_in_block, ghash_out, hashsubkey, ghash_out);

                            // save part of workReg that wasn't processed
                            in_save = workReg.range(511, aadl + 384);
                            in_save_length = 128 - aadl;
                        }
                        else{
                            cipher_0.process(counter_block + i, *key, enc_0);
                            curr_in_block = workReg.range(aadl + i*128 - 1, aadl + (i-1)*128);
                            out_0 = curr_in_block ^ enc_0;
                            authenticator.ghash_partial_128(curr_in_block, ghash_out, hashsubkey, ghash_out);
                        }
                    }
                    if (last){
                        if (i == last_cipher && i == 0){
                            cipher_0.process(counter_block + i, *key, enc_0);
                            out_0 = in_0 ^ enc_0;
                            out_0.range(OFFSET_PAYLOAD - 1, 0) = in_0.range(OFFSET_PAYLOAD - 1, 0);
                            out_0.range(127, last_tx_offset) = 0;
                        }
                        else if (i == 0){
                            cipher_0.process(counter_block + i, *key, enc_0);
                            out_0 = in_0 ^ enc_0;
                            out_0.range(OFFSET_PAYLOAD - 1, 0) = in_0.range(OFFSET_PAYLOAD - 1, 0);
                        }
                        else{
                            cipher_0.process(counter_block + i, *key, enc_0);
                            out_0 = in_0 ^ enc_0;
                            if (i == last_cipher){
                                out_0.range(127, last_tx_offset) = 0;
                            }
                        }
                    }
                }
                else if (last == true){
                    if (last_cipher == i){
                        cipher_0.process(counter_block + i, *key, enc_0);
                        out_0 = in_0 ^ enc_0;
                        out_0.range(127, last_tx_offset) = 0;
                    }
                    else{
                        cipher_0.process(counter_block + i, *key, enc_0);
                        out_0 = in_0 ^ enc_0;
                    }
                }
                else{   // num_stream not 1 or 2 && last == false
                    if(i==0) {
                        new_in_save_length = 128 - in_save_length;
                        curr_in_block = (in_save.range(in_save_length-1, 0), workReg.range(new_in_save_length-1,0));

                        cipher_0.process(counter_block + i, *key, enc_0);
                        out_0 = curr_in_block ^ enc_0;

                        authenticator.ghash_partial_128(curr_in_block, ghash_out, hashsubkey, ghash_out);
                        in_save_length = new_in_save_length; 
                    } else if(i == 3) {
                        curr_in_block = workReg.range(in_save_length + 383, in_save_length + 256);

                        cipher_0.process(counter_block + i, *key, enc_0);
                        out_0 = curr_in_block ^ enc_0;
                        authenticator.ghash_partial_128(curr_in_block, ghash_out, hashsubkey, ghash_out);

                        in_save.range(in_save_length-1, 0) = workReg.range(511, in_save_length + 384);
                    } else {
                        curr_in_block = workReg.range(in_save_length + i*128 - 1, in_save_length + (i-1)*128);

                        cipher_0.process(counter_block + i, *key, enc_0);
                        out_0 = curr_in_block ^ enc_0;

                        authenticator.ghash_partial_128(curr_in_block, ghash_out, hashsubkey, ghash_out);
                    }
                    
                }
                
                // write to out 
                out.data.range(i*128 + 127, i*128) = out_0;
            }
            out.last = last;
            out.keep = keepReg(AXIS_KEEP_WIDTH - 1, 0);
            outStrm.write(out);
		    if (last){
#ifdef __SMARTNIC_PKT_FWD_DEBUG__
			    num_pkt++;
#endif
			    exit = true;
		    }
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

extern "C" void ctr_unified_send(uint16_t table[256],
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

    hls::stream<ap_uint<AXIS_DATA_WIDTH + 1> > dup1Strm("dup1Strm");
#pragma HLS stream variable = dup1Strm depth = 32
#pragma HLS resource variable = dup1Strm core = FIFO_SRL
    hls::stream<ap_uint<AXIS_DATA_WIDTH + 1> > dup2Strm("dup2Strm");
#pragma HLS stream variable = dup2Strm depth = 32
#pragma HLS resource variable = dup2Strm core = FIFO_SRL
    hls::stream<ap_uint<AXIS_KEEP_WIDTH> > keepStrm("keepStrm");
#pragma HLS stream variable = keepStrm depth = 32
#pragma HLS resource variable = keepStrm core = FIFO_SRL
    dupStrm(inStrm, dup2Strm, keepStrm);

    stream_128_CTR(dup2Strm, keepStrm, outStrm);
}
