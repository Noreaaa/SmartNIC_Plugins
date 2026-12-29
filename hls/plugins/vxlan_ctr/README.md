# Combined VXLAN and AES-128-CTR plugin

This experimental SN1000 design links two C++ kernels into one plugin. Both use 512-bit AXI4-Stream with byte zero in bits 7:0. The [connectivity file](vitis_opts.ini) connects the host-to-MAE and MAE-to-host paths. No full-frame buffer is required. The implementation reuses the [existing AES primitive](../ctr_unified/hls/aes.hpp) and processes aligned 16-byte blocks.

| Stream bytes | TX output and RX input |
| --- | --- |
| 0–27 | Clear SmartNIC metadata. Bits 37:24 contain the Ethernet frame length excluding metadata. |
| 28–77 | Clear Ethernet, IPv4, UDP and VXLAN headers. |
| 78 onward | AES-CTR ciphertext of the entire inner Ethernet frame. |

[TX](hls/vxlan_ctr_send.cpp) accepts Ethernet/IPv4 TCP frames of 54–16,333 bytes with IHL 5. It increases the metadata length by 50, builds an IPv4 header with checksum, and uses UDP source 49152, destination 4789, IPv4 UDP checksum zero and the configured VNI. [RX](hls/vxlan_ctr_rec.cpp) checks endpoint identity, lengths, IPv4 checksum, fragmentation, UDP destination and checksum policy, VXLAN flags and VNI. It decrypts before emitting the recovered frame and subtracts 50 from the metadata length. Unmatched packets bypass unchanged without advancing the packet sequence.

## Operating contract

- Supply trusted lengths, one 28-byte metadata prefix per frame, full intermediate beats and contiguous low-byte TKEEP on the final beat. TLAST must agree with the metadata. Malformed stream lengths are outside the contract.
- Program the AXI-Lite control registers before starting either kernel. Use the generated control map for key (128 bits), epoch (64), src_mac and dst_mac (48 each), src_ip and dst_ip (32 each), and vni (24). Use network-order numeric values. Each direction uses a single configured tunnel. The receiving peer uses the same wire endpoints in the same order. Each invocation handles one frame. Enable auto-restart for continued traffic.
- The counter is the big-endian concatenation of epoch (64), matched packet sequence (48) and block index (16). Both endpoints start at sequence zero. Never reuse a counter range with the same key. Assign separate epochs per direction and fresh epochs after any state reset. Stop and reprovision before the sequence reaches its all-ones sentinel.
- Sequence numbers are implicit. Loss, duplication, reordering or an unexpected matching frame desynchronizes the peers. CTR does not authenticate packets. Use this prototype only on controlled, ordered links. There is no claimed wire compatibility with the standalone plugins.
- The extension setup programs select the two routing hubs. A control-plane application still needs to provision the directional configuration and start the kernels.

## Validation

From this directory with Vitis 2025.1 on PATH, run the C simulation using the checked-in vectors.

    make csim

The [testbench](test/tb.cpp) checks 161 vector rows, including 73 encrypted cases, every tail alignment, short frames, UDP bypass and invalid tunnel fields. It compares TX against independently generated wire bytes and supplies the reference ciphertext directly to RX. This catches errors that could cancel in a loopback test. To regenerate the vectors, run python3 test/vectors.py with Python 3.9+ and cryptography installed.

For the local synthesis check, run the following command.

    HLS_PART=xc7z020clg400-1 make synth

Both kernels passed C simulation and generated RTL in Vitis HLS 2025.1. Both estimated 7.882 ns against a 4 ns request on this alternate device, missing the requested period. See the [TX](reports/tx.rpt) and [RX](reports/rx.rpt) estimates. These are pre-route estimates. No SN1000 link, placement, timing closure or board benchmark has been completed for this combination.

Without HLS_PART, synth.tcl uses the original parser's device setting. For platform builds use the [SN1000 flow](../../README.md) with the correct XPFM. Verify the four softhub IDs and versions against that platform before deployment.
