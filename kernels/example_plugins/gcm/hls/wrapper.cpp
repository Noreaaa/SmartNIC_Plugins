//#include <stdint.h>

#include <gmp.h> 
#define __gmp_const const
// #include "/tools/Xilinx/Vitis_HLS/2021.1/include/mpfr.h" 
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


extern "C" void wrapper(ap_uint<128> intext, ap_uint<128> hashsubkey, ap_uint<128> key, 
                    ap_uint<128> j_0, ap_uint<128>& tag,
                    hls::stream<ap_uint<128> >& outStrm){
    #pragma HLS interface axis port = outStrm


    // padded cipher text length + padded AAD length + 128, tag length, key length
    authenticate<128, 128, 128> authenticator;
    // padded CT, padded AAD, 64'len(AAD), 64'len(CT)
    authenticator.process(intext, hashsubkey, key, j_0, tag);

    //for(size_t i = 0; i < 100; i++){
    //    tag = tag % 100;
    //}

    
    outStrm.write(tag);
}