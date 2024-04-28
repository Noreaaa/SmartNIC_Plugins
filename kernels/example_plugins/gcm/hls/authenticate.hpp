#ifndef _XF_SECURITY_AUTHENTICATE_HPP_
#define _XF_SECURITY_AUTHENTICATE_HPP_

#include <ap_int.h>
#include <hls_stream.h>
#include <aes.hpp>
#ifndef __SYNTHESIS__
#include <iostream>
#endif

template <int L, int T, int W> 
/**
*  @tparam L Bit length of padded AAD, padded CT, 64-bit len(AAD), len(CT). 
*               gauranteed to be a multiple of 128
*  @tparam T bit length of the authentication tag which can be 128, 120, 112, 104, or 96
*  @tparam W Bit width of AES key, which is 128, 192 or 256
*/
class authenticate {
   public:
    /**
     * @brief authenticate text input by producing authentication tag
     *
     * @param intext input text to authenticate.
     * @param hashsubkey hashsubkey from encryption of the 0 block
     * @param key 
     * @param j_0 pre-counter block
     * @param tag authentication tag produced
     */
    void process(ap_uint<L> intext, ap_uint<128> hashsubkey, ap_uint<128> key, 
                    ap_uint<128> j_0, ap_uint<T>& tag){}

    private:
    void multiply_blocks(ap_uint<128> in_x, ap_uint<128> in_y, ap_uint<128>& out) {}
    void ghash(ap_uint<L> intext, ap_uint<128> hashsubkey, ap_uint<128>& outtext) {}
};

template <int L, int T, int W> 
void process(ap_uint<L> intext, ap_uint<128> hashsubkey, ap_uint<128> key, 
                    ap_uint<128> j_0, ap_uint<T>& tag){
    
    ap_uint<128> ghash_out; 
    ap_uint<128> gctr_out;
    xf::security::aesEnc<128> cipher;	
    
    ghash(intext, hashsubkey, ghash_out);

    cipher.updateKey(key); //correct?
    cipher.process(j_0, key, gctr_out);
    tag = gctr_out.range(127, (127-(T-1)));
}


template <int L> 
void ghash(ap_uint<L> intext, ap_uint<128> hashsubkey, ap_uint<128>& outtext){
    ap_uint<128> y; 

    y = multiply_blocks(intext.range(127,0), hashsubkey);

    for(int i=0; i<(L/128)-1; i++){
        multiply_blocks((y^intext.range((255 + (128*i)), 128 + (128*i))), hashsubkey, y);
    }

    outtext = y; 
}

void multiply_blocks(ap_uint<128> in_x, ap_uint<128> in_y, ap_uint<128>& out) {
    ap_uint<128> r = 0b11100001;
    r<<120; 

    ap_uint<128> z = 0;
    ap_uint<128> v = in_y; 

    for(int i=0; i<128; i++){

        //if ith bit of in_x is 0, next z = prev z
        // else next z = prev z XOR prev v
        if(in_x.range(i,i)!=0) z ^=v; 

        // if LSB of prev v is 0, next v is prev v>>1
        // else next v is (prev v >>1) XOR r
        if((v & 1)==0) v = (v >> 1);
        else(v = (v >> 1)^r);
    }

    out = z;  
}

#endif