//#include <stdint.h>

#include <gmp.h> 
#define __gmp_const const
// #include "/tools/Xilinx/Vitis_HLS/2021.1/include/mpfr.h" 
#include "ap_int.h"
#include "ap_axi_sdata.h"
#include "hls_stream.h"
#include <stdint.h>
#include <iostream>
//#include "cam.h"

#include "general_def.hpp"
#include "aes.hpp"
#include "authenticate.hpp"

#if !defined(__SYNTHESIS__) && __SMARTNIC_PKT_FWD_DEBUG__ > 1
#include <iostream>
#endif


extern "C" void wrapper(ap_uint<512> intext, ap_uint<128> hashsubkey, ap_uint<128> key, 
                    ap_uint<128> j_0, ap_uint<128>& tag){
    #pragma HLS interface axis port = outStrm


    // tag length, key length
    authenticate<128, 128> authenticator;

   ap_uint<128> intermediate_ghash; 
   authenticator.ghash_round1(intext.range(511,384), hashsubkey, intermediate_ghash);

    for(int i=0; i<(512-128)/128; i++){
        authenticator.ghash_partial_128(intext.range(383 - (i*128), 256 - (i*128)), intermediate_ghash, hashsubkey, intermediate_ghash);
    }

    // for now, hardcode length
   ap_uint<64> aadlen = 0;
   ap_uint<64> ctlen = 512;
   ap_uint<128> lastblock = (aadlen, ctlen);
   authenticator.ghash_partial_128(lastblock, intermediate_ghash, hashsubkey, intermediate_ghash);

   authenticator.produce_tag(intermediate_ghash, hashsubkey, key, j_0, tag);


}