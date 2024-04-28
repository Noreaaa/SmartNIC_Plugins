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

ap_uint<4096> packet_payload;
ap_uint<128> packet_aad; 
ap_uint<64> aad_len;
ap_uint<64> ct_len; 
ap_uint<TAG_LENGTH> authTag; 
ap_uint<128> hashSubkey; 
ap_uint<128> Vi_1;
ap_uint<128> J_0;

void auth_test(){
    packet_aad = 0;
    packet_payload = 789; 

    aad_len = 128;
    ct_len = 4096;
    hashSubkey = 7; 

    Vi_1 = 1234;
    J_0 = Vi_1; // pre-counter block

    // padded cipher text length + padded AAD length + 128, tag length, key length
    authenticate<4096, TAG_LENGTH, 128> authenticator;
    // padded CT, padded AAD, 64'len(AAD), 64'len(CT)
    ap_uint<8> keyArr[16] = {0x00, 0x01, 0x02, 0x03, 0x04, 0x05, 0x06, 0x07,
                             0x08, 0x09, 0x0a, 0x0b, 0x0c, 0x0d, 0x0e, 0x0f};


    ap_uint<128>* key = (ap_uint<128>*)keyArr;
    authenticator.process(packet_aad, hashSubkey, *key, J_0, authTag);
}