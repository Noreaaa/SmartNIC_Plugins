# SmartNIC Plugins in Verilog-2005

The RTL ports follow the [HLS plugins](../hls/plugins/) originally published at
`c8608dca787a19a65ca6b2844cb8babfedb05efb`. The original Vitis targets build HLS.
Use the files below for standalone RTL simulation or synthesis.

| Top | Files | Function |
| --- | --- | --- |
| `pkt_fwd` | `vxlan_parser/pkt_fwd.v` | IPv4 classification, source and destination translation, 50-byte insertion |
| `ctr_unified_send` | `encryption_decryption/{aes128,ctr_stream}.v` | AES-128 CTR transmit |
| `ctr_unified_rec` | Same two files | AES-128 CTR receive |
| `vxlan_ctr_tx` | `vxlan_ctr_tx.v` and all three RTL files above | Encapsulate first, then encrypt the inner Ethernet frame |
| `vxlan_ctr_rx` | `vxlan_ctr_rx.v` and `encryption_decryption/{aes128,ctr_stream}.v` | Decrypt the inner frame, then remove the tunnel |

## Combined VXLAN transmit path

Instantiate `vxlan_ctr_tx` with the mapping, MAC, UDP and VNI pins of
`pkt_fwd` and the key and counter pins of the CTR cores. The top selects
standard encapsulation for IPv4 TCP and UDP. Disabled and unsupported
packets pass through in cleartext. Use an upstream filter if such traffic
must be dropped. The generated outer UDP checksum is zero for IPv4.

| Output byte offsets, zero-based | Contents | CTR |
| --- | --- | --- |
| 0–27 | Updated metadata | Clear |
| 28–69 | Outer Ethernet, IPv4 and UDP | Clear |
| 70–77 | VXLAN flags, reserved fields and VNI | Clear |
| 78 onward | Entire original Ethernet frame including padding | Encrypted |

The cipher samples packet settings from the input first-beat handshake.
The first keystream byte is applied to byte 78 (beat two, byte 14).
Use standard big-endian AES-128 CTR on the inner frame alone to decrypt.
Allocate a distinct counter range for each packet under a key, reserving
four counters per beat after the first encapsulated beat. Supply that
initial counter separately to the receiver. This top does not transmit
a nonce or authentication tag. The standalone receive top starts at byte
70 and is intended for the original UDP layout.

The combined simulation compares the clear prefix and encrypted bytes
against Python encapsulation and a library CTR transform on the inner
frame. It also checks ordering across encrypted and bypass traffic.

## Combined VXLAN receive path

Use `vxlan_ctr_rx` for packets from the combined transmitter. Drive
`enable`, `vni`, `udp_dst`, `key` and `initial_counter` at the first
input handshake. Supply the same key and per-packet counter used by TX.
Reserve the selected port and VNI for encrypted traffic. CTR alone cannot
detect a wrong key, wrong counter or tampering.

RX buffers two beats to classify the clear headers. It expects unfragmented
IPv4 with IHL 5, UDP, the configured port and VNI, VXLAN I flag with zero
reserved bits, and length fields consistent with the metadata. Disabled
or nonmatching traffic passes through unchanged. This streaming interface
assumes valid input framing and does not verify checksums or late truncation.

Matching beats pass through the shared CTR core before decapsulation.
RX restores the 14-bit metadata length by subtracting 50, joins the
28-byte prefix to the first 36 inner bytes, and carries up to 14 bytes
between beats. Downstream stalls propagate to the input.

The RX regression uses independently generated ciphertext plus header
mismatches. The loopback test connects TX directly to RX and compares RX
output against the original input including metadata. Each endpoint advances
its own test counter by 4096 on its respective accepted packet boundary.
This deterministic schedule assumes ordered lossless delivery in simulation.

## Simulation

From the repository root, with Icarus Verilog 11, Python 3.9+ and the Python
`cryptography` package installed, run

```sh
python3 verilog/sim/check.py
```

Set `TRACE=1` to write one VCD per top and layout in this directory.
The testbench injects input gaps and output stalls and checks every valid byte,
KEEP, LAST and stable output while stalled. It covers all 64 tail alignments,
short inputs, mapping hits and misses, bypass, padding and multi-beat frames.
The Python oracles implement the two header layouts and use independent AES
library calls. Receive tests use reference ciphertext. These are functional
RTL checks. HLS co-simulation, board integration and timing remain unverified.

## Common interface

Use one clock and active-high synchronous reset. Transfer a beat when VALID
and READY are both high. The prefix occupies bytes 0 through 27 of the first
beat. Byte zero is `s_data[7:0]`. Use full 64-byte beats and contiguous
low KEEP bits on the final beat. Include metadata in KEEP. Set metadata
bits 37:24 to the Ethernet frame length excluding the prefix and FCS.
Supply well-formed lengths, untagged Ethernet and IPv4 without options.
The RTL exposes direct configuration pins. An AXI-Lite register adapter,
SN1000 packaging and CDC are outside these cores.

## VXLAN parser

Assert `enable` at the first transfer. Program each IPv4 mapping on a rising
edge with `map_we=1`, `map_dst` selecting source (0) or destination (1),
and `map_valid` selecting insert (1) or invalidate (0). Key and value use
network numeric order, e.g. 10.0.0.1 is 32'h0a000001. Each table has
2^INDEX_BITS slots (default 1024). Low key bits index the slot. A new key
replaces its slot, including on collision. Invalidating clears that slot.
A full-tag miss preserves the original IP. A concurrent same-slot first
beat sees the old entry. Reset clears validity. Configuration used for
each packet is captured with the first beat.

* Default `HLS_LAYOUT=1` reproduces the TCP test layout in pkt_fwd.cpp.
  UDP passes through. The first 82 bytes include metadata, Ethernet,
  IPv4 and 20 TCP bytes. Metadata and IPv4 lengths increase by 50.
  A 34-byte copy of the original Ethernet and IPv4 headers with mapped
  IPs follows, then the 600d and deadbeef markers. This experimental
  layout preserves the original checksum field and is for comparison.
* `HLS_LAYOUT=0` emits Ethernet / IPv4 / UDP / VXLAN / original frame.
  Supply outer MACs, UDP ports and 24-bit VNI in network numeric order.
  Set `ENCAP_UDP=1` to include UDP as well as TCP. IPv4 TTL is 64,
  UDP checksum is zero and IPv4 checksum is recomputed. Mapped addresses
  apply to the outer header. This mode deliberately replaces the markers.

Both modes bypass unsupported protocols, disabled operation and metadata
lengths that would overflow after insertion. The carry path uses KEEP for
tail alignment. It emits an extra beat only if valid bytes remain.
The programmable lookup replaces the debug-only HLS map initialization
and pass-by-value lookup. There is no tunnel decapsulation in this kernel.

## Encryption and decryption

Both tops wrap the same iterative AES encryptor. Supply `key` and
`initial_counter` with the first beat of each packet. The first key byte is
bits 127:120. Provision **disjoint counter ranges for every packet under
the same key**, including across resets and directions. Transport the
counter separately to the receiver. CTR alone supplies no authentication.

The kernel follows the HLS fixed byte offset. It passes bytes 0–69 through
and XORs bytes from 70 up to the IPv4 end (42 + IPv4 total length),
preserving Ethernet padding. This layout targets IPv4/UDP. For TCP it
would also transform part of the TCP header. No checksum offload is included.

* Default `HLS_LAYOUT=0` starts a big-endian AES counter at byte 64,
  skipping six keystream bytes for the clear UDP header remainder.
* `HLS_LAYOUT=1` serializes the counter little-endian, starting at
  initial_counter + 8 on beat two to model the two HLS pre-increments.
  Use key bytes 00 through 0f and initial_counter 1234 only for a single
  isolated reference vector. The RTL requires external key and counter
  inputs to avoid hard-coded key material and counter reuse.

The counter advances once per 16-byte lane. Reserve four counters per
beat after the first, including the final partial beat, and prevent wrap.
One AES engine processes four lanes sequentially. This trades throughput
for area compared with four parallel HLS cipher calls.
