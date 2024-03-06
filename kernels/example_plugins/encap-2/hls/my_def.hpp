#ifndef MY_DEF_HPP
#define MY_DEF_HPP


#include "general_def.hpp"


class encapsulation
{

    public:
    
        encapsulation(){
#pragma HLS bind_storage variable=dst_table type=RAM_1P impl=auto
#pragma HLS bind_storage variable=src_table type=RAM_1P impl=auto
        }
        ap_uint<32> src_table[256] = {0};
        ap_uint<32> dst_table[1024] = {0};
    
    
    void hash_src(ap_uint<32> key, ap_uint<8> hash_value){
        // assume all contianer under the same subnet
        hash_value = key.range(7,0);
    
    }
    
    void hash_dst(ap_uint<32> key, ap_uint<10> hash_value){
        // dst hash
        hash_value = key.range(31, 24)<<3 + key.range(23, 16)<<2 + key.range(15, 8)<<1 + key.range(7, 0);
    }
    
    void key_value_set_src(ap_uint<32> key, ap_uint<32> value){
        ap_uint<8> hash;
        hash_src(key, hash);
        src_table[hash] = value;
    }
    
    void key_value_set_dst(ap_uint<32> key, ap_uint<32> value){
        ap_uint<10> hash;
        hash_dst(key, hash);
        dst_table[hash] = value;
    }
    
    
    void key_value_get_src(ap_uint<32> key, ap_uint<32> value){
        ap_uint<8> hash;
        hash_src(key, hash);
        value = src_table[hash];
    }
    
    void key_value_get_dst(ap_uint<32> key, ap_uint<32> value){
        ap_uint<10> hash;
        hash_dst(key, hash);
        value = dst_table[hash];
    }
    
};
#endif
