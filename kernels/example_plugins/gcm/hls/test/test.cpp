// SPDX-License-Identifier: Apache-2.0
// X-SPDX-Copyright-Text: (c) Copyright 2021 Xilinx, Inc.

#include <stdint.h>
#include <iostream>
#include <fstream>
#include <cassert>

#include "ap_int.h"
#include "ap_axi_sdata.h"
#include "hls_stream.h"
#include <aes.hpp>

#include "general_def.hpp"


extern "C" void wrapper(ap_uint<640> intext, ap_uint<128> hashsubkey, ap_uint<128> key, 
                    ap_uint<128> j_0, ap_uint<128>& tag);

ap_uint<128> packet_payload;
ap_uint<64> aad_len;
ap_uint<64> ct_len; 
ap_uint<TAG_LENGTH> authTag; 
ap_uint<128> hashSubkey; 
ap_uint<96> Vi_1;
ap_uint<128> j_0;
ap_uint<32> one; 
ap_uint<256> in_text; 
ap_uint<128> zero_block; 
ap_uint<128> aes_out; 
ap_uint<128> cipher_text;
ap_uint<128> key; 
ap_uint<128> pt_128; 

int main(){

   // packet_payload = 789; 

    aad_len = 0;
    ct_len = 128;
 
    one = 1; 
    zero_block = 0; 

    // Initialize a string with the hexadecimal value
    std::string hexIvValue = "CAFEBABEFACEDBADDECAF888";
    //std::string ptValue = "D9313225F88406E5A55909C5AFF5269A86A7A9531534F7DA2E4C303D8A318A721C3C0C95956809532FCF0E2449A6B525B16AEDF5AA0DE657BA637B391AAFD255";
    std::string pt = "3243f6a8885a308d313198a2e0370734";
    std::string correctCTValue = "2ccda4a5415cb91e135c2a0f78c9b2fd";
    std::string correctTagValue = "b36d1df9b9d5e596f83e8b7f52971cb3";
    std::string keyVal = "FEFFE9928665731C6D6A8F9467308308";
    //std::string keyVal = "2b7e151628aed2a6abf7158809cf4f3c";
    //std::string keyVal = "c3f4fc90 88517fba 6a2dea82 6151e7b2";
    //std::string keyVal = "09cf4f3cabf7158828aed2a62b7e1516";


    // Convert the hexadecimal string to an ap_uint<96> value
    std::stringstream ss;
    ss << std::hex << hexIvValue;
    ss >> Vi_1;
    j_0 = (Vi_1, one);

    // for now, feed authentication the correct CT
    std::stringstream s;
    s << std::hex << correctCTValue;
    s >> cipher_text;

    std::stringstream k;
    k << std::hex << keyVal;
    k >> key;

    std::stringstream p;
    p << std::hex << pt;
    p >> pt_128;

    // Print the 96-bit value
    std::cout << "Vi_1: " << std::hex << Vi_1 << std::endl;
    std::cout << "j_0: " << std::hex << j_0 << std::endl;

    // padded cipher text length + padded AAD length + 128, tag length, key length
    //authenticate<4096, TAG_LENGTH, 128> authenticator;
    // padded CT, padded AAD, 64'len(AAD), 64'len(CT)

    // Key =  FEFFE9928665731C6D6A8F9467308308
    ap_uint<8> keyArr[16] = {0xfe, 0xff, 0xe9, 0x92, 0x86, 0x65, 0x73, 0x1c,
                             0x6d, 0x6a, 0x8f, 0x94, 0x67, 0x30, 0x83, 0x08};


    //ap_uint<128>* key = (ap_uint<128>*)keyArr;
    in_text = (cipher_text, aad_len, ct_len);

    // generate hash subkey
    xf::security::aesEnc<128> cipher;	
    cipher.updateKey(key); //correct?
   // cipher.process(zero_block, key, hashSubkey);
   cipher.process(zero_block, key, aes_out);

    // std::cout << "hash subkey in test.cpp: ";
    //     for (int n = 0; n < 128 / 8; ++n) {
    //         unsigned u = hashSubkey.range(7 + 8 * n, 8 * n).to_uint();
    //         std::cout << std::hex << std::setw(2) << std::setfill('0') << u << std::dec;
    //     }
    //     std::cout << std::endl; 
     std::cout << "aes1" << aes_out << std::endl; 
     std::cout << "aes_out: ";
        for (int n = 0; n < 128 / 8; ++n) {
            unsigned u = aes_out.range(7 + 8 * n, 8 * n).to_uint();
            std::cout << std::hex << std::setw(2) << std::setfill('0') << u << std::dec;
        }
        std::cout << std::endl; 

    //wrapper(in_text, hashSubkey, key, j_0, authTag);

    // if (!out_strm.empty()) {
    //     ap_uint<128> value = out_strm.read();
    //     std::cout << "CT: " << std::hex << value << std::endl;
    // }
    
    // std::cout << "correct CT: " << std::hex << correctCTValue << std::endl;

    // std::cout << "Tag: ";
    // for (int n = 0; n < 128 / 8; ++n) {
    //     unsigned u = authTag.range(7 + 8 * n, 8 * n).to_uint();
    //     std::cout << std::hex << std::setw(2) << std::setfill('0') << u << std::dec;
    // }

    // std::cout << std::endl;

    // std::cout << "correct Tag: " << std::hex << correctTagValue << std::endl;

    // return 0;
}