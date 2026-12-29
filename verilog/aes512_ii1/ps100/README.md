# 100 MHz AES-128 on PYNQ-Z2

Four AES-128 lanes accept one 512-bit beat each clock. At 100 MHz the active pipeline carries **51.2 Gbit/s**. In a 61.598-second board observation the checker recorded **5,875 completed runs, zero resets and zero incorrect beats**. The test exercises the PL encryption datapath with on-chip vectors. Ethernet, VXLAN, CTR and host transfers are outside this measurement.

## What changed

The PS supplies FCLK_CLK0 through a BUFG. The 50 MHz PS reference feeds the IO PLL at 24x and FCLK0 divides by 12. A synchronized FCLKRESETN0 controls startup. The H16 reference still feeds a separate 75 MHz MMCM for comparison. Its LOCKED output only feeds instrumentation.

A 640-bit register stages the four input blocks and their shared 128-bit key after the stimulus ROM. The extra prefetch cycle moves the first input acceptance to cycle 2 and the first output to cycle 12. The AES pipeline keeps its 10-cycle latency (100 ns) and II of 1. The sink must consume every valid output.

## Board results

[1,500 USER1 samples](events.csv) span 61.598 seconds. The finished counter advanced from 109 to 5,984. Each run checks 1,024 distinct rows repeated 1,024 times, giving 64 MiB per run and 367.1875 GiB across the completed runs. The test drains and restarts automatically. The active rate follows from 512 bits times 100 MHz.

| Counter | First | Last | Change |
| --- | ---: | ---: | ---: |
| AES starts | 1 | 1 | 0 |
| AES resets | 0 | 0 | 0 |
| Failed runs | 0 | 0 | 0 |
| Incorrect beats | 0 | 0 | 0 |
| H16 MMCM lock losses | 1 | 23 | 22 |

During a 15-second pause in host polling, the checker completed 1,435 runs while the reference MMCM lost lock six times. This confirms that the observed lock losses no longer reset AES. The underlying H16 clock issue remains unresolved. The test covers a finite observation window.

## Routed implementation

Vivado 2025.1 targeted xc7z020clg400-1. These numbers include stimulus and reference memories, checkers, both clock paths and JTAG diagnostics.

| Metric | Result |
| --- | ---: |
| [Setup / hold slack](reports/timing.rpt) | +0.999 ns / +0.041 ns |
| [Slice LUTs](reports/utilization.rpt) | 29,039 (54.58%) |
| Flip-flops | 11,969 (11.25%) |
| BRAM tiles | 91 (65%) |
| [Routing errors](reports/route.rpt) | 0 |

The [longest path](reports/paths.rpt) runs from key bit x[27] to a lane 2 S-box address input. Routing accounts for 7.767 ns of its 8.285 ns data delay at fanout 12. The [largest fanouts](reports/after.rpt) are JTAG snapshot control (456), capture (444) and AES stage enables (161). Compare the [100 MHz](reports/fan100.csv) and [75 MHz](reports/fan75.csv) path slack tables. Their pin counts include the driver. Empty slack means no timed path was returned.

## Estimated power and energy

Vivado 2025.1 analyzed the [100 MHz clock](reports/clocks.rpt) in the routed board checkpoint. The [power report](reports/power.rpt) gives medium confidence. It uses vectorless switching activity without a simulation activity file. [Warning 33-198](reports/power-warning.txt) says PS7 power was unspecified. Vivado assigned 0 W to the PS7 row even though the PS supplies FCLK0. Actual PS consumption and external board loads are unaccounted for. These are model estimates, not supply measurements.

| Scope | Power | pJ/bit | nJ per 128-bit block | mJ per 64 MiB run | J over 61.598 s |
| --- | ---: | ---: | ---: | ---: | ---: |
| Reported on-chip total | 1.403 W | 27.40 | 3.507 | 14.712 | 86.422 |
| All modeled dynamic | 1.263 W | 24.67 | 3.158 | 13.244 | 77.798 |
| Device static | 0.139 W | 2.71 | 0.347 | 1.458 | 8.562 |
| Four AES lanes, dynamic only | 1.090 W | 21.29 | 2.725 | 11.430 | 67.142 |

The AES hierarchy is part of the dynamic row. Its four lanes contribute 274, 273, 272 and 271 mW respectively. The remaining 173 mW of modeled dynamic power includes test and clock infrastructure. Vivado rounds the total and components independently. The earlier 75 MHz MMCM build has different circuitry and activity assumptions, so its power is not a frequency-only baseline.

At 51.2 Gbit/s, dividing active payload rate by reported total gives 36.49 Gbit/s/W. Energy per bit is power divided by payload rate. Each test run takes 1,048,576 input clocks plus 19 clocks for prefetch, drain and restart. Window energy assumes constant estimated power over the host-timed interval, including partial runs. The [calculator](energy.py) uses the archived [samples](events.csv).

    python energy.py

The build writes fresh reports in the working directory. To analyze an existing matching checkpoint and compare its results with the archived workload, run the following commands.

    vivado -mode batch -source power.tcl -tclargs routed.dcp
    python energy.py power.rpt events.csv

## Reproduce

Run from this directory. Python 3 reads the archived measurements. Icarus Verilog exercises a shortened 256-beat test with simulated clock loss and a separate PS reset. Vivado builds the bitstream and routed checkpoint from the included sources.

    python analyze.py events.csv
    bash test.sh
    vivado -mode batch -source build.tcl
    vivado -mode batch -source fanout.tcl -tclargs routed.dcp fan100.csv

**Use a dedicated PYNQ-Z2 with a 50 MHz PS reference and the expected idle boot state.** Connect only the intended target. The program option changes the shared PS IO PLL, PL clock, reset and level shifters and replaces the volatile PL image. Avoid running it alongside an OS or active peripherals. It does not write flash. Power cycling restores boot configuration.

    xsdb observe.tcl program > hardware.log
    python analyze.py hardware.log

To sample an already running image without reconfiguration, use xsdb observe.tcl instead. Save output as UTF-8. The analyzer writes capture.csv separately from the archived events.csv. USER1 samples are asynchronous. Use repeated readings of cumulative counters. The script accounts for 32-bit clock counter wrap between samples. Frequency estimates use host timestamps and are approximate.
