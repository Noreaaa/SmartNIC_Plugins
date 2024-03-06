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


// ****************************************************************************** //
// ************************* S T R U C T U R E S  ******************************* //
// ****************************************************************************** //

// header structure
struct headers {
    pseudo_hdr_t       pseudo_hdr;
    eth_mac_t          eth;
    vlan_t[2]          vlan;
    ipv4_t             ipv4;
}

// user metadata structure
struct metadata {
}

// User-defined errors
error {
    InvalidIPv4HdrLen,
    InvalidIPv4RFC781Type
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
            VLAN_TYPE    : parse_vlan;
            QINQ_TYPE    : parse_vlan;
            VLAN_TYPE1   : parse_vlan;
            VLAN_TYPE2   : parse_vlan;
            VLAN_TYPE3   : parse_vlan;
            IPV4_TYPE    : parse_ipv4;
            default      : accept;
        }
    }
    
    state parse_vlan {
        packet.extract(hdr.vlan.next);
        transition select(hdr.vlan.last.tpid) {
           VLAN_TYPE    : parse_vlan;
           QINQ_TYPE    : parse_vlan;
           VLAN_TYPE1   : parse_vlan;
           VLAN_TYPE2   : parse_vlan;
           VLAN_TYPE3   : parse_vlan;
           IPV4_TYPE    : parse_ipv4;
           default      : accept;
        }
    }    
    
    state parse_ipv4 {
        packet.extract(hdr.ipv4);
        // RFC781 length is >= 3. Check if IPv4 lenght is >= 8 words before extracting
        verify(hdr.ipv4.hdr_len >= 8, error.InvalidIPv4HdrLen);
        transition accept;
    }
    
     
}


// ****************************************************************************** //
// **************************  P R O C E S S I N G   **************************** //
// ****************************************************************************** //

control MyProcessing(inout headers hdr,
                     inout metadata meta,
                     inout standard_metadata_t smeta)
{
    // Dummy Direct Tables as counters
    bit<1> dummy  = 0;

    // Table hits
    bool match_rfc781_hit       = false;    
    bool blacklist_rfc781_hit   = false;
    bool blacklist_rfc781_hit_1 = false;
    bool blacklist_rfc781_hit_2 = false;
    bool blacklist_rfc781_hit_3 = false;
    bool blacklist_rfc781_hit_4 = false;
    bool blacklist_rfc781_hit_5 = false;
    bool blacklist_rfc781_hit_6 = false;
    bool blacklist_rfc781_hit_7 = false;
    bool blacklist_rfc781_hit_8 = false;
    
    // *************************** //
    // **** Actions *** //
    // *************************** //
    action drop_pkt() {
        smeta.drop = 1;
    }
    
    // *************************** //
    // **** Table Declarations *** //
    // *************************** //
    // The following tables operate in parallel using the same key.
    // If a hit occurs on both tables then the drop_pkt() action will
    // always occur regardless of the timestamp modify.

    table MATCH_RFC781 {
        key = { hdr.ipv4.dst : exact; } 
        actions = { 
	    drop_pkt;
            NoAction;
        }
        size = 1024;
    }
   
    table BLACKLIST_RFC781 {
        key = { hdr.ipv4.src : exact; } 
        actions = { 
            drop_pkt;
            NoAction;
        }
        size = 1024;
    }

    table BLACKLIST_RFC781_1 {
        key = { hdr.ipv4.src : exact; } 
        actions = { 
            drop_pkt;
            NoAction;
        }
        size = 1024;
    }

    table BLACKLIST_RFC781_2 {
        key = { hdr.ipv4.src : exact; } 
        actions = { 
            drop_pkt;
            NoAction;
        }
        size = 1024;
    }
    
    table BLACKLIST_RFC781_3 {
        key = { hdr.ipv4.src : exact; } 
        actions = { 
            drop_pkt;
            NoAction;
        }
        size = 1024;
    }

    table BLACKLIST_RFC781_4 {
        key = { hdr.ipv4.src : exact; } 
        actions = { 
            drop_pkt;
            NoAction;
        }
        size = 1024;
    }

    table BLACKLIST_RFC781_5 {
        key = { hdr.ipv4.src : exact; } 
        actions = { 
            drop_pkt;
            NoAction;
        }
        size = 1024;
    }

    table BLACKLIST_RFC781_6 {
        key = { hdr.ipv4.src : exact; } 
        actions = { 
            drop_pkt;
            NoAction;
        }
        size = 1024;
    }

    table BLACKLIST_RFC781_7 {
        key = { hdr.ipv4.src : exact; } 
        actions = { 
            drop_pkt;
            NoAction;
        }
        size = 1024;
    }

    table BLACKLIST_RFC781_8 {
        key = { hdr.ipv4.src : exact; } 
        actions = { 
            drop_pkt;
            NoAction;
        }
        size = 1024;
    }

    table IPV4_CNT {
        key = { dummy : exact; }
        actions = { NoAction; }
        direct_match = true;
    }
        
    table DROP_CNT {
        key = { dummy : exact; }
        actions = { NoAction; }
        direct_match = true;
    }
        
    table TSTAMP_MOD_CNT {
        key = { dummy : exact; }
        actions = { NoAction; }
        direct_match = true;
    }

    apply {
        if (hdr.ipv4.isValid()) {
            IPV4_CNT.apply();
        
            match_rfc781_hit       = MATCH_RFC781.apply().hit;
            blacklist_rfc781_hit   = BLACKLIST_RFC781.apply().hit;
            blacklist_rfc781_hit_1 = BLACKLIST_RFC781_1.apply().hit;
            blacklist_rfc781_hit_2 = BLACKLIST_RFC781_2.apply().hit;
            blacklist_rfc781_hit_3 = BLACKLIST_RFC781_3.apply().hit;
            blacklist_rfc781_hit_4 = BLACKLIST_RFC781_4.apply().hit;
            blacklist_rfc781_hit_5 = BLACKLIST_RFC781_5.apply().hit;
            blacklist_rfc781_hit_6 = BLACKLIST_RFC781_6.apply().hit;
            blacklist_rfc781_hit_7 = BLACKLIST_RFC781_7.apply().hit;
            blacklist_rfc781_hit_8 = BLACKLIST_RFC781_8.apply().hit;
            
            // Increment timestamp modify count if a hit occurs only on table MATCH_RFC781
            if (match_rfc781_hit) {
                TSTAMP_MOD_CNT.apply();
            }
            
            // Increment drop count if a hit occurs on table BLACKLIST_RFC781
            if (blacklist_rfc781_hit) {
                DROP_CNT.apply();
            }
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
        packet.emit(hdr.vlan);
        packet.emit(hdr.ipv4);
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

