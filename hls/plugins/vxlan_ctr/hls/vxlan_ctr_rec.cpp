// SPDX-License-Identifier: Apache-2.0
#include "combined.hpp"
extern "C" void vxlan_ctr_rec(Axis& inStrm, Axis& outStrm, Block key, ap_uint<64> epoch,
    ap_uint<48> src_mac, ap_uint<48> dst_mac, ap_uint<32> src_ip, ap_uint<32> dst_ip, ap_uint<24> vni) {
#pragma HLS INTERFACE axis port=inStrm
#pragma HLS INTERFACE axis port=outStrm
#pragma HLS INTERFACE s_axilite port=key bundle=control
#pragma HLS INTERFACE s_axilite port=epoch bundle=control
#pragma HLS INTERFACE s_axilite port=src_mac bundle=control
#pragma HLS INTERFACE s_axilite port=dst_mac bundle=control
#pragma HLS INTERFACE s_axilite port=src_ip bundle=control
#pragma HLS INTERFACE s_axilite port=dst_ip bundle=control
#pragma HLS INTERFACE s_axilite port=vni bundle=control
#pragma HLS INTERFACE s_axilite port=return bundle=control
    packet<false>(inStrm,outStrm,key,epoch,src_mac,dst_mac,src_ip,dst_ip,vni);
}
