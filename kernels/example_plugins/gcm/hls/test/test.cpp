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


extern "C" void wrapper(ap_uint<128> intext, ap_uint<128> hashsubkey, ap_uint<128> key, 
                    ap_uint<128> j_0, ap_uint<128>& tag, hls::stream<ap_uint<128> >& outStrm);

ap_uint<128> packet_payload;
ap_uint<64> aad_len;
ap_uint<64> ct_len; 
ap_uint<TAG_LENGTH> authTag; 
ap_uint<128> hashSubkey; 
ap_uint<96> Vi_1;
ap_uint<128> j_0;
ap_uint<32> one; 


int main(){

   // packet_payload = 789; 

    aad_len = 128;
    ct_len = 4096;
    hashSubkey = 7; 
    one = 1; 

    // Initialize a string with the hexadecimal value
    std::string hexIvValue = "ee283a3fc75575e33efd4887";
    std::string ptValue = "d5de42b461646c255c87bd2962d3b9a2";
    std::string correctCTValue = "2ccda4a5415cb91e135c2a0f78c9b2fd";
    std::string correctTagValue = "b36d1df9b9d5e596f83e8b7f52971cb3";

    // Convert the hexadecimal string to an ap_uint<96> value
    std::stringstream ss;
    ss << std::hex << hexIvValue;
    ss >> Vi_1;
    j_0 = (Vi_1, one);

    std::stringstream s;
    s << std::hex << ptValue;
    s >> packet_payload;

    // Print the 96-bit value
    std::cout << "Vi_1: " << std::hex << Vi_1 << std::endl;
    std::cout << "j_0: " << std::hex << j_0 << std::endl;

    // padded cipher text length + padded AAD length + 128, tag length, key length
    //authenticate<4096, TAG_LENGTH, 128> authenticator;
    // padded CT, padded AAD, 64'len(AAD), 64'len(CT)

    // Key = 7fddb57453c241d03efbed3ac44e371c
    ap_uint<8> keyArr[16] = {0x7f, 0xdd, 0xb5, 0x74, 0x53, 0xc2, 0x41, 0xd0,
                             0x3e, 0xfb, 0xed, 0x3a, 0xc4, 0x4e, 0x37, 0x1c};


    ap_uint<128>* key = (ap_uint<128>*)keyArr;
    hls::stream<ap_uint<128> > out_strm("out_strm");
    wrapper(packet_payload, hashSubkey, *key, j_0, authTag, out_strm);

    if (!out_strm.empty()) {
        ap_uint<128> value = out_strm.read();
        std::cout << "CT: " << std::hex << value << std::endl;
    }
    
    std::cout << "correct CT: " << std::hex << correctCTValue << std::endl;

    std::cout << "Tag: ";
    for (int n = 0; n < 128 / 8; ++n) {
        unsigned u = authTag.range(7 + 8 * n, 8 * n).to_uint();
        std::cout << std::hex << std::setw(2) << std::setfill('0') << u << std::dec;
    }

    std::cout << std::endl;

    std::cout << "correct Tag: " << std::hex << correctTagValue << std::endl;

    return 0;
}