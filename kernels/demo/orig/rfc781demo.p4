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
// RFC781 Header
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
// type[0]   : Copy Flag. Set to 0 for RFC781
// type[2:1] : Class. Set to 2 for RFC781
// type[7:3] : Option. Set to 4 for RFC781.
// flags     : must be set to 3.

const bit<8>  RFC781_TYPE       = 0x44; // Option number = 4. Option class = 2. Copy = 0
const bit<1>  RFC781_TYPE_C     = 0x0;  // Copy
const bit<2>  RFC781_TYPE_CLASS = 0x2;  // Class
const bit<5>  RFC781_TYPE_OPT   = 0x4;  // Option
const bit<4>  RFC781_FLAGS      = 0x3;  // Internet ID field are prespecified when flags = 3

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


// *************************************

header ipv4_rfc781_hdr_t {
    bit<8>  type;
    bit<8>  length;
    bit<8>  offset;
    bit<4>  overflw;
    bit<4>  flags;
}

header ipv4_rfc781_t {
    bit<32> internet_id;
    bit<32> timestamp;
}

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
    vlan_t[2]          vlan;
    ipv4_t             ipv4;
    ipv4_rfc781_hdr_t  ipv4_rfc781_hdr;
    ipv4_rfc781_t      ipv4_rfc781_0;
    ipv4_rfc781_t      ipv4_rfc781_1;
    ipv4_rfc781_t      ipv4_rfc781_2;
    ipv4_rfc781_t      ipv4_rfc781_3;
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
        transition parse_ipv4_rfc781_hdr;
    }
    
    state parse_ipv4_rfc781_hdr {
        packet.extract(hdr.ipv4_rfc781_hdr);
        // Verify that the offset < length.
        verify(hdr.ipv4_rfc781_hdr.type[7:0] == RFC781_TYPE && hdr.ipv4_rfc781_hdr.flags == RFC781_FLAGS, error.InvalidIPv4RFC781Type);
        
        // Max of 4 ID/timestamps are possible as there is a limit of 40 octets.
        // Offset is specified as the no. of ocets from the beginning of the option to the
        // end of the timestamps. 
        // ID + Timestamp = 8 octets.
        transition select(hdr.ipv4_rfc781_hdr.offset) {
            29 : parse_ipv4_rfc781_0;
            21 : parse_ipv4_rfc781_1;
            13 : parse_ipv4_rfc781_2;
            5 : parse_ipv4_rfc781_3;
            default : accept;
        }
    }
        
    state parse_ipv4_rfc781_0 {
        packet.extract(hdr.ipv4_rfc781_0);
        transition parse_ipv4_rfc781_1;
    }
    
    state parse_ipv4_rfc781_1 {
        packet.extract(hdr.ipv4_rfc781_1);
        transition parse_ipv4_rfc781_2;
    }
    
    state parse_ipv4_rfc781_2 {
        packet.extract(hdr.ipv4_rfc781_2);
        transition parse_ipv4_rfc781_3;
    }
    
    state parse_ipv4_rfc781_3 {
        packet.extract(hdr.ipv4_rfc781_3);        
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
    bit<16> ipv4_hdr_chk_inv           = 0;
    bit<16> ipv4_rfc781_offset_update  = 0;
    bit<19> checksum_stage1a           = 0;
    bit<19> checksum_stage1b           = 0;
    bit<19> checksum_stage2a           = 0;
    bit<19> checksum_stage2b           = 0;
    bit<19> checksum_stage3            = 0;
    bit<19> checksum_stage4            = 0;
    bit<16> checksum_stage5            = 0;
    bit<16> checksum_stage6            = 0;
    
    // Dummy Direct Tables as counters
    bit<1> dummy  = 0;

    // Table hits
    bool match_rfc781_hit     = false;    
    bool blacklist_rfc781_hit = false;
    
    // *************************** //
    // **** Actions *** //
    // *************************** //
    action drop_pkt() {
        smeta.drop = 1;
    }
    
    action modify_ipv4_rfc781_timestamp() {
        hdr.ipv4_rfc781_3.timestamp = smeta.ingress_timestamp[31:0];
        
        // Set to zeros for verification purposes as SDNet model does not support timestamp
        //hdr.ipv4_rfc781_3.timestamp = 0x00000000;
        
        // Increment offset by 8
        hdr.ipv4_rfc781_hdr.offset = hdr.ipv4_rfc781_hdr.offset + 8;
        
        // update checksum
        hdr.ipv4.hdr_chk = checksum_stage6;
        
    }
  
    // *************************** //
    // **** Table Declarations *** //
    // *************************** //
    // The following tables operate in parallel using the same key.
    // If a hit occurs on both tables then the drop_pkt() action will
    // always occur regardless of the timestamp modify.

    table MATCH_RFC781 {
        key = { hdr.ipv4_rfc781_3.internet_id : exact; } 
        actions = { 
            modify_ipv4_rfc781_timestamp;
            NoAction;
        }
        //size = 16;
        size = 1024;
        //size = 8192;
    }
   
    table BLACKLIST_RFC781 {
        key = { hdr.ipv4_rfc781_3.internet_id : exact; } 
        actions = { 
            drop_pkt;
            NoAction;
        }
        //size = 16;
        size = 1024;
        //size = 8192;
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
        // checksum update
        // Offset increment will always be 8. No need ot unroll this, add it when generating the new checksum
        ipv4_rfc781_offset_update = 0x0800;
        
        // unroll the timestamp from the current checksum, taking account of the carry at each unroll stage.
        ipv4_hdr_chk_inv = ~(hdr.ipv4.hdr_chk);
           
        checksum_stage1a = (bit<19>)ipv4_hdr_chk_inv       - (bit<19>)hdr.ipv4_rfc781_3.timestamp[15:0];
        checksum_stage1b = (bit<19>)checksum_stage1a[15:0] - (bit<19>)checksum_stage1a[16:16];

        checksum_stage2a = (bit<19>)checksum_stage1b       - (bit<19>)hdr.ipv4_rfc781_3.timestamp[31:16];
        checksum_stage2b = (bit<19>)checksum_stage2a[15:0] - (bit<19>)checksum_stage2a[16:16];
        
        // generate the new checksum and account for the carry bits
        checksum_stage3 = (bit<19>)checksum_stage2b  + (bit<19>)smeta.ingress_timestamp[15:0] + (bit<19>)smeta.ingress_timestamp[31:16] + (bit<19>)ipv4_rfc781_offset_update;
        
        checksum_stage4 = (bit<19>)checksum_stage3[15:0]  + (bit<19>)checksum_stage3[18:16];
        checksum_stage5 = (bit<16>)checksum_stage4[15:0]  + (bit<16>)checksum_stage4[16:16];
        
        checksum_stage6 = ~checksum_stage5;

        // Dummy Direct Tables are used here to take advantage of their debug lookup counters.
        // A separate Direct Table is created for each type of counter that is required and a lookup.
        // of those tables is performed to trigger an increment of the corresponding lookup counter.
        if (hdr.ipv4.isValid()) {
            IPV4_CNT.apply();
        }    

        if (hdr.ipv4_rfc781_3.isValid()) {
            if (hdr.ipv4_rfc781_hdr.offset < hdr.ipv4_rfc781_hdr.length) {
                match_rfc781_hit     = MATCH_RFC781.apply().hit;
                blacklist_rfc781_hit = BLACKLIST_RFC781.apply().hit;
                
                // Increment timestamp modify count if a hit occurs only on table MATCH_RFC781
                if (match_rfc781_hit && !blacklist_rfc781_hit) {
                    TSTAMP_MOD_CNT.apply();
                }
                
                // Increment drop count if a hit occurs on table BLACKLIST_RFC781
                if (blacklist_rfc781_hit) {
                    DROP_CNT.apply();
                }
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
        packet.emit(hdr.ipv4_rfc781_hdr);
        packet.emit(hdr.ipv4_rfc781_0);
        packet.emit(hdr.ipv4_rfc781_1);
        packet.emit(hdr.ipv4_rfc781_2);
        packet.emit(hdr.ipv4_rfc781_3);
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

