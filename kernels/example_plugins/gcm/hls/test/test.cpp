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


extern "C" void wrapper(ap_uint<512> intext, ap_uint<128> hashsubkey, ap_uint<128> key, 
                    ap_uint<128> j_0, ap_uint<128>& tag);

ap_uint<128> packet_payload;
ap_uint<64> aad_len;
ap_uint<64> ct_len; 
ap_uint<TAG_LENGTH> authTag; 
ap_uint<128> hashSubkey; 
ap_uint<96> Vi_1;
ap_uint<128> j_0;
ap_uint<32> one; 
ap_uint<512> in_text; 
ap_uint<128> zero_block; 
ap_uint<128> aes_out; 
ap_uint<512> cipher_text;
ap_uint<128> key; 
ap_uint<128> pt_128; 
ap_uint<512> pt_512;

int main(){

   // packet_payload = 789; 

    aad_len = 0;
    ct_len = 128;
 
    one = 1; 
    zero_block = 0; 

    // Initialize a string with the hexadecimal value
    std::string hexIvValue = "CAFEBABEFACEDBADDECAF888";
    std::string ptValue = "D9313225F88406E5A55909C5AFF5269A86A7A9531534F7DA2E4C303D8A318A721C3C0C95956809532FCF0E2449A6B525B16AEDF5AA0DE657BA637B391AAFD255";
    //std::string pt = "3243f6a8885a308d313198a2e0370734";
    std::string correctCTValue = "42831EC2217774244B7221B784D0D49CE3AA212F2C02A4E035C17E2329ACA12E21D514B25466931C7D8F6A5AAC84AA051BA30B396A0AAC973D58E091473F5985";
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
    p << std::hex << ptValue;
    p >> pt_512;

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
    in_text = (cipher_text);

    // generate hash subkey
    xf::security::aesEnc<128> cipher;	
    cipher.updateKey(key); //correct?
    cipher.process(zero_block, key, hashSubkey);

    std::cout << "hashsubkey: " << hashSubkey << std::endl;  

    wrapper(in_text, hashSubkey, key, j_0, authTag);

    std::cout << "tag is: " << authTag << std::endl;
    std::cout << "tag sb: 4D5C2AF327CD64A62CF35ABD2BA6FAB4" << std::endl; 

    // return 0;
}