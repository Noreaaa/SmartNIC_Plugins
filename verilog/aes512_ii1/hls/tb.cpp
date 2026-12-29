#include <ap_int.h>
#include <cstdio>
#include "vectors.h"
typedef ap_uint<128> word;
word aes_pipe(word block, word key);
int main(){
    for(int i=0;i<256;i++){
        word block(inputs[i][0],16), key(inputs[i][1],16), expected(inputs[i][2],16);
        word got=aes_pipe(block,key);
        if(got!=expected){printf("FAIL %d\n",i);return 1;}
    }
    puts("PASS 256 AES-128 blocks");
    return 0;
}
