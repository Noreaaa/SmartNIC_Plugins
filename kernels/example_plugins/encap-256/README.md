
Preamble
--------

This is the HLS version of packet forward plugin copied here from master and updated 
to reflect and use the latest platform changes and Vitis.  This flow extends the plugin 
by connecting the XO to the platform and creating the xclbin. 

The Makefile shows how the XO and xclbin are created. It is expected that Vitis 2020.2 is 
in the path and the hls kernel sources are in the hls directory at the same level.

Vitis link step takes a configuration file that specifies the kernels and connectivity.
It is specified in the system.cfg file. 

## Prerequisite

The Makefile needs the PLATFORM variable set correctly pointing to the to the right 
version of the platform directory depending on your physical location


Packet Forward between mae2p & p2vnr for POC HLS flows.
-------------------------------------------------------

This is the packet forward plugin generated from HLS connected between mae2p and p2vnr.
Basically, this HLS module receives Ethernet packet from input AXI stream, and transmits the
untouched/modified/inserted packet to output AXI stream, or simply drops the whole packet.

This plugin can be controled by an AXI-MM (AXI-lite port), which specifies the UDP port and value-modification table.

## Prerequisite

As VU23P has beta support in 2020.2 tools,
it has to be enabled by adding following content to `$HOME/.Xilinx/Vivado/Vivado_init.tcl`.

```
enalbe_beta_device xcv*
```

Without this configuration Vivado synthesis will fail.

## How to run HLS test

```
cd hls/test
vitis_hls -f run_hls.tcl
```

Since HLS cannot support infinite loop in design, a macro named `__SMARTNIC_PKT_FWD_DEBUG__` is added into code
to limit the looping to be just sufficient to finish the tests.
The `run_hls.tcl` script will automatically define this macro.

The configuration file `settings.tcl` can be used to enable/disable test flows of Csim or Cosim.
By default both flows are enabled with corresponding variable set to `1`, toggle to `0` to disable.

## How to Build.

### Compile C++ to xo with HLS

```
vitis_hls -f hls/hls_gen_xo.tcl
```

**NOTE**: Frequency (CP) will be reported multiple times during the compilation. First by HLS estimation then by
Vivado synthesis. The latter is much more accurate.

### Link the bitstream

TO-DO.
