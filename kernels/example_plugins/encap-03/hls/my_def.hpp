#ifndef MY_DEF_HPP
#define MY_DEF_HPP


#include "general_def.hpp"
#define VXLAN_UDP_PORT 4789
/*
 * VXLAN FLAG
 * ---------------------------------
 * | R | R | R | R | I | R | R | R |
 * ---------------------------------
 */
#define LEN_VXLAN_FLAG 8
#define LEN_VXLAN_RESERVED 24
#define LEN_VXLAN_VNI 24
#define LEN_VXLAN_RESERVED_2 8

#define LEN_VXLAN_HDR 64
#define LEN_INNER_ETH 112 
#define LEN_INNER_IP 160
#define LEN_INNER_UDP 64

#define OFFSET_VXLAN_HDR (OFFSET_UDP + 64) % 512
#define OFFSET_INNER_ETH_HDR (OFFSET_VXLAN_HDR + LEN_VXLAN_HDR) % 512
#define OFFSET_INNER_IP_HDR (OFFSET_INNER_ETH_HDR + LEN_INNER_ETH) % 512
#define OFFSET_INNER_UDP_HDR (OFFSET_INNER_IP_HDR + LEN_INNER_IP) % 512
#define OFFSET_INNER_PAYLOAD (OFFSET_INNER_UDP_HDR + LEN_INNER_UDP) % 512


#define KEY_W 32
#define VALUE_W 32
#define MAX_KEY 256


typedef struct {
    ap_uint<10> key;
    ap_uint<24> vni;
    ap_uint<32> new_ip_dst;
    ap_uint<32> new_ip_src;
} KeyValuePair;

typedef struct {
    KeyValuePair data[MAX_KEY];
    int size;
}

ap_uint<10> hash(ap_uint<32> original_src, ap_uint<32> original_dst){
    original_src << 
} 

void set(KeyValueStore *store, ap_uint<10> key, ap_uint<24> vni) { 

