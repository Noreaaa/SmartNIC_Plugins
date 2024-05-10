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
#include <authenticate.hpp>

#include "general_def.hpp"


// extern "C" void wrapper(ap_uint<512> intext, ap_uint<128> hashsubkey, ap_uint<128> key, 
//                     ap_uint<128> j_0, ap_uint<128>& tag);

ap_uint<128> packet_payload;
ap_uint<64> aad_len;
ap_uint<64> ct_len; 
ap_uint<TAG_LENGTH> authTag; 
ap_uint<TAG_LENGTH> authTagDec;
ap_uint<128> hashsubkey; 
ap_uint<96> Vi_1;
ap_uint<128> j_0;
ap_uint<32> one; 
ap_uint<640> in_text; 
ap_uint<128> zero_block; 
ap_uint<128> aes_out; 
ap_uint<480> cipher_text;
ap_uint<512> plaintext;
ap_uint<128> key; 
ap_uint<128> pt_128; 
ap_uint<512> pt_512;
ap_uint<480> pt_480; 
ap_uint<160> aad_160; 
ap_uint<96> zero_96;
ap_uint<32> zero_32; 

int main(){

   // packet_payload = 789; 

    zero_96 = 0; 
    zero_32 = 0; 
    aad_len = 0;
    ct_len = 128;
 
    one = 1; 
    zero_block = 0; 
    key = ap_uint<128>("0xFEFFE9928665731C6D6A8F9467308308");
    Vi_1 = ap_uint<128>("0xCAFEBABEFACEDBADDECAF888");
    pt_512 = ap_uint<512>("0xD9313225F88406E5A55909C5AFF5269A86A7A9531534F7DA2E4C303D8A318A721C3C0C95956809532FCF0E2449A6B525B16AEDF5AA0DE657BA637B391AAFD255");
    pt_480 = ap_uint<480>("0xD9313225F88406E5A55909C5AFF5269A86A7A9531534F7DA2E4C303D8A318A721C3C0C95956809532FCF0E2449A6B525B16AEDF5AA0DE657BA637B39");
    aad_160 = ap_uint<160>("0x3AD77BB40D7A3660A89ECAF32466EF97F5D3D585");

    j_0 = (Vi_1, one);
    // Print the 96-bit value
    std::cout << "Vi_1: " << std::hex << Vi_1 << std::endl;
    std::cout << "j_0: " << std::hex << j_0 << std::endl;

    in_text = (aad_160, pt_480);

    // generate hash subkey
    xf::security::aesEnc<128> cipher;	
    cipher.updateKey(key); //correct?
    cipher.process(zero_block, key, hashsubkey);

    std::cout << "hashsubkey: " << hashsubkey << std::endl;  

    //wrapper(in_text, hashsubkey, key, j_0, authTag);
     authenticate<128, 128> authenticator;

   ap_uint<128> intermediate_ghash; 
   ap_uint<128> intermediate_enc;

    // authenticate first 128-bits of aad
   authenticator.ghash_round1(in_text.range(639,512), hashsubkey, intermediate_ghash);
   //std::cout<<"CT is "<< (in_text.range(511,384) ^ intermediate_enc) << std::endl;

   //authenticate rest of aad concat with zeros
   authenticator.ghash_partial_128((in_text.range(511, 480), zero_96), intermediate_ghash, hashsubkey, intermediate_ghash);

   // encrypt first 128 bits of cipher text, and authenticate
   cipher.process(j_0 + 1, key, intermediate_enc);
   cipher_text.range(479,352) = in_text.range(479,352) ^ intermediate_enc;
   authenticator.ghash_partial_128((in_text.range(479,352) ^ intermediate_enc), intermediate_ghash, hashsubkey, intermediate_ghash);

   // encrypt next 128 bits
   cipher.process(j_0 + 2, key, intermediate_enc);
   cipher_text.range(351,224) = in_text.range(351,224) ^ intermediate_enc;
   authenticator.ghash_partial_128((in_text.range(351,224) ^ intermediate_enc), intermediate_ghash, hashsubkey, intermediate_ghash);

   // encrypt next 128 bits
   cipher.process(j_0 + 3, key, intermediate_enc);
   cipher_text.range(223,96) = in_text.range(223,96) ^ intermediate_enc;
   authenticator.ghash_partial_128((in_text.range(223,96) ^ intermediate_enc), intermediate_ghash, hashsubkey, intermediate_ghash);

   // encrypt last 96 bits, authenticate with padded 0s
   cipher.process(j_0 + 4, key, intermediate_enc);
   cipher_text.range(95,0) = in_text.range(95,0) ^ intermediate_enc.range(127,32);
   authenticator.ghash_partial_128(((in_text.range(95,0) ^ intermediate_enc.range(127,32)), zero_32), intermediate_ghash, hashsubkey, intermediate_ghash);

    // for(int i=0; i<(512-128)/128; i++){
    //     cipher.process(j_0 + 2+i, key, intermediate_enc);
    //     authenticator.ghash_partial_128(in_text.range(383 - (i*128), 256 - (i*128))^ intermediate_enc, intermediate_ghash, hashsubkey, intermediate_ghash);
    //     cipher_text.range(383 - (i*128), 256 - (i*128)) = in_text.range(383 - (i*128), 256 - (i*128))^ intermediate_enc;
    //    // std::cout<<"CT is "<< (in_text.range(383 - (i*128), 256 - (i*128))^ intermediate_enc) << std::endl;
    // }

    // for now, hardcode length
   ap_uint<64> aadlen = 160;
   ap_uint<64> ctlen = 480;
   ap_uint<128> lastblock = (aadlen, ctlen);
   authenticator.ghash_partial_128(lastblock, intermediate_ghash, hashsubkey, intermediate_ghash);

   authenticator.produce_tag(intermediate_ghash, hashsubkey, key, j_0, authTag);

    std::cout << "CT is: " << cipher_text << std::endl; 
    std::cout << "CT sb: 0x42831EC2217774244B7221B784D0D49CE3AA212F2C02A4E035C17E2329ACA12E21D514B25466931C7D8F6A5AAC84AA051BA30B396A0AAC973D58E091" << std::endl; 
    std::cout << "tag is: " << authTag << std::endl;
    std::cout << "tag sb: F07C2528EEA2FCA1211F905E1B6A881B" << std::endl; 

    // xf::security::aesEnc<128> cipher_dec;	
    // cipher_dec.updateKey(key); 
    // ap_uint<128> intermediate_dec; 


    // cipher_dec.process(j_0+1, key, intermediate_dec);
    // plaintext.range(511, 384) = cipher_text.range(511, 384) ^ intermediate_dec;
    // authenticator.ghash_round1(cipher_text.range(511,384), hashsubkey, intermediate_ghash);

    // for(int i=0; i<((512-128)/128); i++){
    //     cipher_dec.process(j_0 + 2 + i, key, intermediate_dec);
    //     plaintext.range(383-(i*128), 256-(i*128)) = cipher_text.range(383-(i*128), 256-(i*128)) ^ intermediate_dec;
    //     authenticator.ghash_partial_128(cipher_text.range(383 - (i*128), 256 - (i*128)), intermediate_ghash, hashsubkey, intermediate_ghash);
    // }
    // authenticator.ghash_partial_128(lastblock, intermediate_ghash, hashsubkey, intermediate_ghash);

    //  std::cout << "PT is: " << plaintext << std::endl; 

    // authenticator.produce_tag(intermediate_ghash, hashsubkey, key, j_0, authTagDec);
    // int result = authenticator.verify_tag(authTagDec, authTag);
    // if(result ==0){
    //     std::cout << "AUTH SUCCESS" << std::endl;
    // } else{
    //     std::cout << "AUTH FAIL" << std::endl; 
    // }

   

    return 0;
}