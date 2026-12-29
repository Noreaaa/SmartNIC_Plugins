# SmartNIC plugins for VXLAN and AES-128-CTR

This repository offers two implementation paths. The original **Vitis HLS** plugins process packets on the fly in the programmable logic of an AMD Alveo SN1000 SmartNIC. The **Verilog** path provides standalone RTL, packet tests and a four-lane AES benchmark on PYNQ-Z2.

| Function | C++ / Vitis HLS | Verilog |
| --- | --- | --- |
| VXLAN parsing and encapsulation | [VXLAN parser](hls/plugins/VXLAN_parser/) | [Packet forwarder](verilog/vxlan_parser/) |
| AES-128-CTR encryption and decryption | [CTR plugin](hls/plugins/ctr_unified/) | [CTR stream](verilog/encryption_decryption/) |
| Combined tunnel and encryption | [TX and RX plugin](hls/plugins/vxlan_ctr/) | [TX](verilog/vxlan_ctr_tx.v) and [RX](verilog/vxlan_ctr_rx.v) |
| Four-lane AES primitive | [HLS lane source](verilog/aes512_ii1/hls/) | [100 MHz board test](verilog/aes512_ii1/ps100/) |

The HLS sources moved from the former kernels directory to [hls/](hls/). The [combined plugin](hls/plugins/vxlan_ctr/README.md) leaves the outer Ethernet, IPv4, UDP and VXLAN headers visible while encrypting the inner Ethernet frame. RX validates the tunnel, decrypts the inner bytes and removes the outer headers. This experimental version assumes ordered, lossless traffic and trusted packet lengths.

## UniNet results on the SN1000 data path

[UniNet: Accelerating the Container Network Data Plane in IaaS Clouds](https://doi.org/10.1109/CLOUD62652.2024.00023), IEEE CLOUD 2024, studies offloading container tunneling to a SmartNIC. The [authors' published abstract at IBM Research](https://research.ibm.com/publications/uninet-accelerating-the-container-network-data-plane-in-iaas-clouds) reports these system-level results against the evaluated CNI baselines.

| Metric | Reported result |
| --- | ---: |
| CNI throughput | 7.08× on average |
| Tail latency | 41.6% lower |
| RX CPU usage | Reduced by up to a factor of 5.6 |
| TX CPU usage | Reduced by up to a factor of 4.02 |

These figures cover the UniNet system. The new combined HLS plugin has separate [C simulation and synthesis checks](hls/plugins/vxlan_ctr/#validation). Its SN1000 throughput and latency remain unmeasured.

## Verilog benchmark

The [PYNQ-Z2 results](verilog/aes512_ii1/ps100/README.md) cover the AES primitive alone. Four 128-bit lanes accept one 512-bit beat per cycle at 100 MHz, giving **51.2 Gbit/s** during active cycles. Over 61.598 seconds, 5,875 runs completed with zero AES resets or incorrect beats. The [power estimate](verilog/aes512_ii1/ps100/reports/power.rpt) attributes 1.090 W of dynamic power to the four lanes. This benchmark excludes packet processing, PCIe and network traffic.

## Getting started

- [HLS build and SN1000 deployment](hls/README.md) covers the platform, metadata and XCLBIN flow.
- [Combined HLS simulation](hls/plugins/vxlan_ctr/README.md) checks TX ciphertext and RX recovery against independent vectors.
- [Verilog setup and tests](verilog/README.md) covers packet simulation and interface details.

## License

This project includes code adapted from the Xilinx SmartNIC Plugin Developer Kit.

Original work:
Copyright (c) 2021, Xilinx Inc.

Licensed under the Apache License, Version 2.0.
You may obtain a copy of the License at:
http://www.apache.org/licenses/LICENSE-2.0

Modifications have been made to the original code.
