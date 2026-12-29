# Four-lane AES-128 pipeline on PYNQ-Z2

**Latest board test** — [100 MHz PS FCLK0 build and results](ps100/README.md). The four lanes sustained 51.2 Gbit/s during active cycles with zero AES resets across 5,875 completed runs. The [100 MHz power and energy estimate](ps100/README.md#estimated-power-and-energy) gives 1.090 W of AES dynamic power (21.29 pJ/bit) and 1.403 W of modeled on-chip power (27.40 pJ/bit). PS7 power was unspecified. The 100 MHz build has its own scripts and reports in [ps100](ps100/). This directory retains the original 75 MHz MMCM experiment for comparison.

## Original 75 MHz MMCM experiment

The four lanes accept one 512-bit beat per clock and return the first result ten clocks later. At 75 MHz this gives **38.4 Gbit/s during uninterrupted runs**. The board recorded 14 clock lock losses during the diagnostic run. Each cleared a completed test. Continuous operation across resets remains unverified.

## Interface and architecture

Connect [aes512.v](aes512.v) to a producer that asserts ap_start when input is valid. A transfer requires ap_ready. Each lane processes bits 128*i +: 128 with the most significant byte first. The four lanes share one 128-bit key per beat. The key may change each cycle. Sample ap_return on ap_done. The sink must accept every result because there is no output backpressure. ap_rst is synchronous and active high.

[The HLS source](hls/aes_pipe.cpp) unrolls all ten AES rounds and pipelines the key schedule with the data. Each generated lane has 100 dual-read S-box arrays. Before synthesis, 30 arrays use block ROM in rounds 1–3 and 70 use distributed ROM in rounds 4–10. The percentages describe ROM mapping choices, not device utilization. The test encrypts independent blocks to check the primitive. A packet system still needs mode logic, flow control and packet handling. The rates below exclude VXLAN, CTR, Ethernet, DDR and host traffic.

## Performance, power and area

The target is xc7z020clg400-1 with Vivado 2025.1. The board uses a 125 MHz input on H16 and an MMCM with a multiplier of 6 and a divider of 10.

| Metric | Four-lane core at 50 MHz | Diagnostic board at 75 MHz |
| --- | ---: | ---: |
| Initiation interval | 1 cycle | 1 cycle |
| Pipeline latency | 200 ns | 133.33 ns |
| Payload rate during active cycles | 25.6 Gbit/s | 38.4 Gbit/s |
| Slice LUTs | 28,151 | 28,868 |
| Flip-flops | 9,126 | 11,201 |
| BRAM tiles | 57 | 91 |
| DSPs | 0 | 0 |
| Setup slack | +4.219 ns | +2.841 ns |
| Hold slack | +0.111 ns | +0.056 ns |

The [50 MHz figures](reports/core50) are from an earlier out-of-context core implementation with internal paths constrained. The [75 MHz column](reports/board75) includes the clock network, input and reference memories, comparator, counters and JTAG interface. These builds have different boundaries. The board used 54.26% of LUTs, 10.53% of registers and 65% of BRAM. No maximum clock sweep was performed.

**Estimated total on-chip power is 1.244 W** for the entire 75 MHz diagnostic design, including 1.109 W dynamic and 0.135 W device static. Vivado reports medium confidence with no simulation activity file. This vectorless estimate does not establish measured board power, full-load energy per bit or the AES-only contribution.

To reproduce the PPA reports, run [build.tcl](build.tcl). After routing, inspect [timing](reports/timing.rpt) for clock period and slack, [utilization](reports/utilization.rpt) for FPGA resources, and [power](reports/power.rpt) for switching assumptions and confidence. The top-level reports come from a rebuild of the diagnostic sources. Run vivado -mode batch -source core.tcl for the standalone core. To estimate workload power, annotate representative switching activity from a full-rate run using read_saif, check hierarchy mapping and coverage, then rerun report_power. Measure supply voltage and current under matched idle and active loads for physical measurements. Document the rails and whether idle consumption was subtracted.

## Board evidence

Each run streams 1,024 reference rows 1,024 times, or 64 MiB. The input window lasts 1,048,576 / 75,000,000 seconds (13.98 ms). The checker compares every output bit and checks valid timing. Run python summarize.py to check the archived counters. The diagnostic takes 600 snapshots, not 600 independent tests.

[Recorded USER1 samples](events.csv) show 15 completions with zero failed runs and zero mismatched beats. All 14 resets followed a synchronized LOCKED falling edge by two datapath cycles. The 125 MHz observer counted 14 lock losses independently. Between samples 3 and 4 the host paused reads for 15 seconds and five more losses occurred. This identifies the reset trigger. The underlying reason for lock loss remains open. The test stops after completion until reset, so the observation interval includes idle time.

Counters survive datapath resets. The columns loss and rise125 count lock falls and reset rises on the reference clock. falls, rises and matched count datapath events and their two-cycle matches. cleared counts resets with done high. starts includes the initial release. Flags from bit 7 to bit 0 are reference lock, reference reset, datapath reset, stall, timing error, mismatch, done and pass. USER1 capture is asynchronous. Compare stable reads and use the on-chip matched counter for event ordering.

## Reproduce

Run from this directory. The supplied ROM contents and vectors are sufficient. Bash and Icarus Verilog run the RTL tests. The diagnostic simulation uses a shortened test and injects a lock loss and a separate reset.

    bash test.sh
    vivado -mode batch -source build.tcl

With a PYNQ-Z2 connected, the first command below replaces the volatile PL configuration. The second reads existing counters without programming. Connect only the intended target. The script checks for a single XC7Z020.

    xsdb observe.tcl program
    xsdb observe.tcl

Optional regeneration uses Python with cryptography for the vectors and Vitis HLS 2025.1 for the lane. The original HLS scheduling target was 20 ns. Vivado constrains the complete board separately at 75 MHz.

    python vectors.py
    python split.py
    vitis-run --mode hls --tcl hls/hls.tcl

To regenerate the lane, copy the Verilog and ROM data from aes_hls/sol/syn/verilog into this directory, verify the ROM indices against the stage enables, run python map.py 70, and repeat both tests and implementation. HLS-generated resource estimates predate the ROM mapping changes.
