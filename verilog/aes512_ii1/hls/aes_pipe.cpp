#include <ap_int.h>
#include "sbox.h"
typedef ap_uint<128> word;
typedef ap_uint<8> byte_t;

static byte_t xt(byte_t a) {
#pragma HLS INLINE
    return byte_t(a<<1) ^ byte_t(a[7] ? 0x1b : 0);
}

// One 128-bit block per invocation. Byte 0 is the most significant byte.
word aes_pipe(word block, word key) {
#pragma HLS PIPELINE II=1
    const unsigned char rc[10]={1,2,4,8,16,32,64,128,27,54};
    word state=block ^ key;
    rounds: for(int r=0;r<10;r++){
#pragma HLS UNROLL
        byte_t a[16], k[16], b[16];
#pragma HLS ARRAY_PARTITION variable=a complete
#pragma HLS ARRAY_PARTITION variable=k complete
#pragma HLS ARRAY_PARTITION variable=b complete
        for(int i=0;i<16;i++){
#pragma HLS UNROLL
            int src=(i+4*(i%4))%16;
            a[i]=S[(unsigned)state.range(127-8*src,120-8*src)];
            k[i]=key.range(127-8*i,120-8*i);
        }
        for(int i=0;i<4;i++){
#pragma HLS UNROLL
            k[i]^=S[k[12+(i+1)%4]];
        }
        k[0]^=rc[r];
        for(int i=4;i<16;i++){
#pragma HLS UNROLL
            k[i]^=k[i-4];
        }
        for(int c=0;c<16;c+=4){
#pragma HLS UNROLL
            byte_t t=a[c]^a[c+1]^a[c+2]^a[c+3];
            for(int j=0;j<4;j++){
#pragma HLS UNROLL
                int i=c+j;
                b[i]=a[i];
                if(r!=9) b[i]^=t^xt(a[i]^a[c+(j+1)%4]);
            }
        }
        for(int i=0;i<16;i++){
#pragma HLS UNROLL
            key.range(127-8*i,120-8*i)=k[i];
            state.range(127-8*i,120-8*i)=b[i]^k[i];
        }
    }
    return state;
}
