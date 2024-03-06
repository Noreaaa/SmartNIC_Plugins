#ifndef MY_DEF_HPP
#define MY_DEF_HPP


#include "general_def.hpp"
#include "ap_int.h"

#define RANDOM_MAX_32 0xFFFFFFFF
#define RANDOM_MAX_64 0xFFFFFFFFFFFFFFFF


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

// a safe versioni to address hash conflicts, but use more resources
class secure_encapsulation_128
{

    public:
        ap_uint<64> my_function_64() {
            ap_uint<64> random_num = rand() % RANDOM_MAX_64; // generate a random number between 0 and HLS_RAND_MAX
            return random_num;
        } 
        
        ap_uint<32> my_function_32() {
            ap_uint<32> random_num = rand() % RANDOM_MAX_64; // generate a random number between 0 and HLS_RAND_MAX
            return random_num;
        } 
        secure_encapsulation_128(){
#pragma HLS bind_storage variable=dst_table type=RAM_1P impl=auto
#pragma HLS bind_storage variable=src_table type=RAM_1P impl=auto
        }
        ap_uint<32> src_table[256] = {0};
        ap_uint<64> dst_table[128] = {0};
    
    void init_table(){
        for(int i = 0; i < 256; ++i){
            src_table[i] = my_function_32();
        }
        for(int j = 0; j < 128; ++j){
            dst_table[j] = my_function_64();
        }
    }

    void hash_src(ap_uint<32> key, ap_uint<8> hash_value){
        // assume all contianer under the same subnet
        hash_value = key.range(7,0);
    
    }
    
    void hash_dst(ap_uint<32> key, ap_uint<7> hash_value){
        // dst hash
        hash_value = key.range(31, 25)<<4 + key.range(24, 18)<<3 + key.range(17, 11)<<2 + key.range(10, 4)<<1 + key.range(3, 0);
    }
    
    void key_value_set_src(ap_uint<32> key, ap_uint<32> value){
        ap_uint<8> hash;
        hash_src(key, hash);
        src_table[hash] = value;
    }
    
    void key_value_set_dst(ap_uint<32> key, ap_uint<32> value){
        ap_uint<7> hash;
        hash_dst(key, hash);
        dst_table[hash].range(31,0) = value;
        dst_table[hash].range(63,32) = key;
    }
    
    
    void key_value_get_src(ap_uint<32> key, ap_uint<32> value){
        ap_uint<8> hash;
        hash_src(key, hash);
        value = src_table[hash];
    }
    
    void key_value_get_dst(ap_uint<32> key, ap_uint<32> value){
        ap_uint<7> hash;
        hash_dst(key, hash);
        if (key == dst_table[hash].range(63,32))
            value = dst_table[hash].range(32, 0);
        else
        {
            //raise exception
            // to do
            value = 0;
        }
    }
};

class secure_encapsulation_256
{

    public:
        ap_uint<64> my_function_64() {
            ap_uint<64> random_num = rand() % RANDOM_MAX_64; // generate a random number between 0 and HLS_RAND_MAX
            return random_num;
        } 
        
        ap_uint<32> my_function_32() {
            ap_uint<32> random_num = rand() % RANDOM_MAX_64; // generate a random number between 0 and HLS_RAND_MAX
            return random_num;
        } 
    
        secure_encapsulation_256(){
#pragma HLS bind_storage variable=dst_table type=RAM_1P impl=auto
#pragma HLS bind_storage variable=src_table type=RAM_1P impl=auto
        }
        ap_uint<32> src_table[256] = {0};
        ap_uint<64> dst_table[256] = {0};
    
    void init_table(){
        for(int i = 0; i < 256; ++i){
            src_table[i] = i;
        }
        for(int j = 0; j < 256; ++j){
            dst_table[j] = j;
        }
    }
    
    void hash_src(ap_uint<32> key, ap_uint<8> hash_value){
        // assume all contianer under the same subnet
        hash_value = key.range(7,0);
    
    }
    
    void hash_dst(ap_uint<32> key, ap_uint<8> hash_value){
        // dst hash
        hash_value = key.range(31, 24)<<3 + key.range(23, 16)<<2 + key.range(15, 8)<<1 + key.range(7, 0);
    }
    
    void key_value_set_src(ap_uint<32> key, ap_uint<32> value){
        ap_uint<8> hash;
        hash_src(key, hash);
        src_table[hash] = value;
    }
    
    void key_value_set_dst(ap_uint<32> key, ap_uint<32> value){
        ap_uint<8> hash;
        hash_dst(key, hash);
        dst_table[hash].range(31,0) = value;
        dst_table[hash].range(63,32) = key;
    }
    
    
    void key_value_get_src(ap_uint<32> key, ap_uint<32> value){
        ap_uint<8> hash;
        hash_src(key, hash);
        value = src_table[hash];
    }
    
    void key_value_get_dst(ap_uint<32> key, ap_uint<32> value){
        ap_uint<8> hash;
        hash_dst(key, hash);
        if (key == dst_table[hash].range(63,32))
            value = dst_table[hash].range(32, 0);
        else
        {
            //raise exception
            // to do
            value = 0;
        }
    }
    
};

class secure_encapsulation_512
{

    public:
        ap_uint<64> my_function_64() {
            ap_uint<64> random_num = rand() % RANDOM_MAX_64; // generate a random number between 0 and HLS_RAND_MAX
            return random_num;
        } 
        
        ap_uint<32> my_function_32() {
            ap_uint<32> random_num = rand() % RANDOM_MAX_64; // generate a random number between 0 and HLS_RAND_MAX
            return random_num;
        } 
    
        secure_encapsulation_512(){
#pragma HLS bind_storage variable=dst_table type=RAM_1P impl=auto
#pragma HLS bind_storage variable=src_table type=RAM_1P impl=auto
        }
        ap_uint<32> src_table[256] = {0};
        ap_uint<64> dst_table[512] = {0};
    
    void init_table(){
        for(int i = 0; i < 256; ++i){
            src_table[i] = i;
        }
        for(int j = 0; j < 256; ++j){
            dst_table[j] = j;
        }
    }
    
    void hash_src(ap_uint<32> key, ap_uint<8> hash_value){
        // assume all contianer under the same subnet
        hash_value = key.range(7,0);
    
    }
    
    void hash_dst(ap_uint<32> key, ap_uint<9> hash_value){
        // dst hash
        hash_value = key.range(31, 24)<<3 + key.range(23, 16)<<2 + key.range(15, 8)<<1 + key.range(7, 0);
    }
    
    void key_value_set_src(ap_uint<32> key, ap_uint<32> value){
        ap_uint<8> hash;
        hash_src(key, hash);
        src_table[hash] = value;
    }
    
    void key_value_set_dst(ap_uint<32> key, ap_uint<32> value){
        ap_uint<9> hash;
        hash_dst(key, hash);
        dst_table[hash].range(31,0) = value;
        dst_table[hash].range(63,32) = key;
    }
    
    
    void key_value_get_src(ap_uint<32> key, ap_uint<32> value){
        ap_uint<8> hash;
        hash_src(key, hash);
        value = src_table[hash];
    }
    
    void key_value_get_dst(ap_uint<32> key, ap_uint<32> value){
        ap_uint<9> hash;
        hash_dst(key, hash);
        if (key == dst_table[hash].range(63,32))
            value = dst_table[hash].range(32, 0);
        else
        {
            //raise exception
            // to do
            value = 0;
        }
    }
    
};

class secure_encapsulation_1024
{

    public:
        ap_uint<64> my_function_64() {
            ap_uint<64> random_num = rand() % RANDOM_MAX_64; // generate a random number between 0 and HLS_RAND_MAX
            return random_num;
        } 
        
        ap_uint<32> my_function_32() {
            ap_uint<32> random_num = rand() % RANDOM_MAX_64; // generate a random number between 0 and HLS_RAND_MAX
            return random_num;
        } 
    
        secure_encapsulation_1024(){
#pragma HLS bind_storage variable=dst_table type=RAM_1P impl=auto
#pragma HLS bind_storage variable=src_table type=RAM_1P impl=auto
        }
        ap_uint<32> src_table[256] = {0};
        ap_uint<64> dst_table[1024] = {0};
    
    void init_table(){
        for(int i = 0; i < 256; ++i){
            src_table[i] = my_function_32();
        }
        for(int j = 0; j < 1024; ++j){
            dst_table[j] = my_function_64();
        }
    }
    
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
        dst_table[hash].range(31,0) = value;
        dst_table[hash].range(63,32) = key;
    }
    
    
    void key_value_get_src(ap_uint<32> key, ap_uint<32> value){
        ap_uint<8> hash;
        hash_src(key, hash);
        value = src_table[hash];
    }
    
    void key_value_get_dst(ap_uint<32> key, ap_uint<32> value){
        ap_uint<10> hash;
        hash_dst(key, hash);
        if (key == dst_table[hash].range(63,32))
            value = dst_table[hash].range(32, 0);
        else
        {
            //raise exception
            // to do
            value = 0;
        }
    }
    
};

#endif
