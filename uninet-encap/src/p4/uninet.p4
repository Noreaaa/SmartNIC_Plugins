// SPDX-License-Identifier: Apache-2.0
// X-SPDX-Copyright-Text: (c) Copyright 2021 Xilinx, Inc.

#include <core.p4>
#include <xsa.p4>

typedef bit<48> MacAddr;
typedef bit<32> IPv4Addr;

const bit<16> VLAN_TYPE    = 0x8100;
const bit<16> QINQ_TYPE    = 0x88A8;
const bit<16> VLAN_TYPE1   = 0x9100;
const bit<16> VLAN_TYPE2   = 0x9200;
const bit<16> VLAN_TYPE3   = 0x9300;
const bit<16> IPV4_TYPE    = 0x0800;
const bit<8>  UDP_TYPE     = 0x11;


// **************************************
// UNINET Header
// **************************************
//
// 0               7               15              23              31
// +---------------+---------------+---------------+---------------+
// |     type      |    length     |    offset     |overflw| flags |
// +---------------+---------------+---------------+---------------+
// |                          internet ID                          |
// +---------------+---------------+---------------+---------------+
// |                          time stamp                           |
// +---------------+---------------+---------------+---------------+
//
// type[0]   : Copy Flag. Set to 0 for UNINET
// type[2:1] : Class. Set to 2 for UNINET
// type[7:3] : Option. Set to 4 for UNINET.
// flags     : must be set to 3.

const bit<8>  UNINET_TYPE       = 0x44; // Option number = 4. Option class = 2. Copy = 0
const bit<1>  UNINET_TYPE_C     = 0x0;  // Copy
const bit<2>  UNINET_TYPE_CLASS = 0x2;  // Class
const bit<5>  UNINET_TYPE_OPT   = 0x4;  // Option
const bit<4>  UNINET_FLAGS      = 0x3;  // Internet ID field are prespecified when flags = 3

/*************************************************************************
*********************** H E A D E R S  ***********************************
*************************************************************************/

header pseudo_hdr_t {
    bit<224> hdr_content;
}

header eth_mac_t {
    MacAddr dmac; // Destination MAC address
    MacAddr smac; // Source MAC address
    bit<16> type; // Tag Protocol Identifier
}

header vlan_t {
    bit<3>  pcp;  // Priority code point
    bit<1>  cfi;  // Drop eligible indicator
    bit<12> vid;  // VLAN identifier
    bit<16> tpid; // Tag protocol identifier
}

header ipv4_t {
    bit<4>   version;  // Version (4 for IPv4)
    bit<4>   hdr_len;  // Header length in 32b words
    bit<8>   tos;      // Type of Service
    bit<16>  length;   // Packet length in 32b words
    bit<16>  id;       // Identification
    bit<3>   flags;    // Flags
    bit<13>  offset;   // Fragment offset
    bit<8>   ttl;      // Time to live
    bit<8>   protocol; // Next protocol
    bit<16>  hdr_chk;  // Header checksum
    IPv4Addr src;      // Source address
    IPv4Addr dst;      // Destination address
}

#define UDP_PORT_VXLAN 4789
#define UDP_PROTO 17
#define IPV4_ETHTYPE 0x800

header vxlan_t {
    bit<8>  flags;
    bit<24> reserved;
    bit<24> vni;
    bit<8>  reserved_2;
}

header udp_t {
    bit<16> srcPort;
    bit<16> dstPort;
    bit<16> length_;
    bit<16> checksum;
}

// *************************************

//header ipv4_uninet_hdr_t {
//    bit<8>  type;
//    bit<8>  length;
//    bit<8>  offset;
//    bit<4>  overflw;
//    bit<4>  flags;
//}

//header ipv4_uninet_t {
//    bit<32> internet_id;
//    bit<32> timestamp;
//}

//header ipv4_opt_t {
//    varbit<320> options; // IPv4 options - length = (ipv4.hdr_len - 5) * 32
//}

// ****************************************************************************** //
// ************************* S T R U C T U R E S  ******************************* //
// ****************************************************************************** //

// header structure
struct headers {
    pseudo_hdr_t       pseudo_hdr;
    eth_mac_t          eth;
    ipv4_t             ipv4;
    udp_t	       udp;
    vxlan_t	       vxlan;
    eth_mac_t          inner_eth;
    ipv4_t             inner_ipv4;
}


// user metadata structure
struct metadata {
}

// User-defined errors
error {
    InvalidIPv4HdrLen,
    InvalidIPv4UNINETType
}


// ****************************************************************************** //
// *************************** P A R S E R  ************************************* //
// ****************************************************************************** //

parser MyParser(packet_in packet,
                out headers hdr,
                inout metadata meta,
                inout standard_metadata_t smeta) {
    
    state start {
        transition parse_pseudo_hdr;
    }
    
    state parse_pseudo_hdr {
        packet.extract(hdr.pseudo_hdr);
        transition parse_eth;
    }
    
    state parse_eth {
        packet.extract(hdr.eth);
        transition select(hdr.eth.type) {
            IPV4_TYPE   : parse_ipv4;
            default     : accept;
        }
    }
    
    state parse_ipv4 {
        packet.extract(hdr.ipv4);
        // UNINET length is >= 3. Check if IPv4 lenght is >= 8 words before extracting
        verify(hdr.ipv4.hdr_len >= 8, error.InvalidIPv4HdrLen);
	transition accept;
    }

    // state parse_udp {
    //     packet.extract(hdr.udp);
    //     transition select(hdr.udp.dstPort) {
    //         UDP_PORT_VXLAN: parse_vxlan;
    //         default: accept;
    //      }
    // }

    // state parse_vxlan {
    //     packet.extract(hdr.vxlan);
    //     transition parse_inner_eth;
    // }

    // state parse_inner_eth {
    //     packet.extract(hdr.inner_eth);
    //     transition select(hdr.eth.type) {
    //         IPV4_ETHTYPE: parse_inner_ipv4;
    //         default: accept;
    //     }
    // }

    // state parse_inner_ipv4 {
    //     packet.extract(hdr.inner_ipv4);
    //     transition accept;
    // }
}


// ****************************************************************************** //
// **************************  P R O C E S S I N G   **************************** //
// ****************************************************************************** //

control MyProcessing(inout headers hdr,
                     inout metadata meta,
                     inout standard_metadata_t smeta)
{
    bit<16> ipv4_hdr_chk_inv           = 0;
    bit<16> ipv4_uninet_offset_update  = 0;
    bit<19> checksum_stage1a           = 0;
    bit<19> checksum_stage1b           = 0;
    bit<19> checksum_stage2a           = 0;
    bit<19> checksum_stage2b           = 0;
    bit<19> checksum_stage3            = 0;
    bit<19> checksum_stage4            = 0;
    bit<16> checksum_stage5            = 0;
    bit<16> checksum_stage6            = 0;
    
    // Dummy Direct Tables as counters
    bit<10> dummy  = 0;

    // Table hits
    bool match_uninet_hit     = false;    
    bool blacklist_uninet_hit = false;
    
    // *************************** //
    // **** Actions *** //
    // *************************** //
    action drop_pkt() {
        smeta.drop = 1;
    }
    
    //action modify_ipv4_uninet_timestamp() {
    //    hdr.ipv4_uninet_3.timestamp = smeta.ingress_timestamp[31:0];
    //    
    //    // Set to zeros for verification purposes as SDNet model does not support timestamp
    //    //hdr.ipv4_uninet_3.timestamp = 0x00000000;
    //    
    //    // Increment offset by 8
    //    hdr.ipv4_uninet_hdr.offset = hdr.ipv4_uninet_hdr.offset + 8;
    //    
    //    // update checksum
    //    hdr.ipv4.hdr_chk = checksum_stage6;
    //    
    //}

    action dummy_action() {}
  
    action vxlan_encap() {
        // as simple as set outer headers as invalid
        hdr.udp.setValid();
        hdr.vxlan.setValid();
        hdr.inner_eth.setValid();
        hdr.inner_ipv4.setValid();
    }

    table t_vxlan_term {
        key = { dummy : exact; }
        actions = {
            vxlan_encap();
            NoAction;
        }
    }

    //table t_forward_l2 {
    //    key = { dummy : exact; }
    //    // key = {
    //    //     hdr.inner_eth.dmac : exact;
    //    // }
    //    actions = {
    //        NoAction;
    //        drop_pkt;
    //    }
    //}

    // *************************** //
    // **** Table Declarations *** //
    // *************************** //
    // The following tables operate in parallel using the same key.
    // If a hit occurs on both tables then the drop_pkt() action will
    // always occur regardless of the timestamp modify.
    apply {
        if (hdr.ipv4.isValid()) {
          t_vxlan_term.apply();
        }
    }
}

// ****************************************************************************** //
// ***************************  D E P A R S E R  ******************************** //
// ****************************************************************************** //
control MyDeparser(packet_out packet, 
                   in headers hdr,
                   inout metadata meta, 
                   inout standard_metadata_t smeta) {
    apply {
        packet.emit(hdr.pseudo_hdr);
        packet.emit(hdr.eth);
        packet.emit(hdr.ipv4);
	packet.emit(hdr.udp);
	packet.emit(hdr.vxlan);
        packet.emit(hdr.inner_eth);
        packet.emit(hdr.inner_ipv4);
    }
}


// ****************************************************************************** //
// *******************************  M A I N  ************************************ //
// ****************************************************************************** //

XilinxPipeline(
    MyParser(), 
    MyProcessing(), 
    MyDeparser()
) main;

