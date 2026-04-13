# SN1000 SmartNIC Plugins Repo

## Introduction

These Plugins are custom streaming processors written in HLS, and built using Vitis. The plugins are designed to be implemented on SN1000 SmartNIC board on the plugin (PL) region. Currently contains 2 plugins, one is AES-128 encryption-decryption in CTR mode, the other is a VXLAN parser. 


## Contents

## Requirements

The AMD Alveo™ SN1000 Accelerator Card
Vivado HLS 2020.2
Vitis HLS 2020.2

## ### How to Use/Build

The plugins required a metadata to define which part of the plugin region they should stay, the meata is stored in a subdirectory `meta` of the main plugin directory.
Then Bitstream can be generated using Vitis HLS. To load on the SN1000 board 

### Metadata build
Plugins should store their metadata in a subdirectory `meta` of the
main plugin directory.

The  script and headers to compile it, and a Makefile
target to wrap them for convenience:
```
make -C /path/to/pdk PLUGIN=/path/to/my/plugin meta
```

This will generate a metadata binary for your plugin in `/path/to/my/plugin/build/`


### XCLBIN build
Building the xclbin is done in two stages:
1. Build the raw xclbin
2. Use xclbinutil to embed metadata

The PDK provides a Makefile target to do both of these with a single command.
To use it, the plugin should have a top-level Makefile which has a target
`xclbin` to build the raw xclbin. It should write the build product to the path
specified in the variable `$(XCLBIN)`.

To build the plugin:
```
make -C . PLUGIN=/path/to/my/plugin xclbin
```
This will generate the raw and metadata-embedded xclbins in:
```
/path/to/my/plugin/build/<plugin_name>.raw.xclbin
/path/to/my/plugin/build/<plugin_name>.xclbin
```

The makefile uses `xclbinutil` to produce the metadata-embedded xclbin.  By
default, this program is picked up from the PATH environment variable. This can
be overridden when invoking make as follows:
```
make -C . PLUGIN=/path/to/my/plugin XCLBINUTIL=/path/to/xclbinutil xclbin
```
### program the board 

To load a plugin, make sure SN1000 SmartNIC is properly set up and decide its interface name.

Get status of all existing plugins:
```
xnpradmin ioctl=<interface> status plugin
```

Disable all existing plugin extensions:
```
xnpradmin ioctl=<interface> disable all
```

Load a new plugin:
```
xnpradmin ioctl=<interface> program <plugin>.xclbin
```

enable the loaded plugins:
```
xnpradmin ioctl=<interface> enable all
```

you can also enable a single plugin by specifying uuid shown in status:
```
xnpradmin ioctl=<interface> <uuid>
```

### XCLBIN Helper scripts

The helper scripts that plugin xclbin Makefiles may
wish to use:

```
common/scripts/generate_plugin_xo.tcl
```

## License

This project includes code adapted from the Xilinx SmartNIC Plugin Developer Kit.

Original work:
Copyright (c) 2021, Xilinx Inc.

Licensed under the Apache License, Version 2.0.
You may obtain a copy of the License at:
http://www.apache.org/licenses/LICENSE-2.0

Modifications have been made to the original code.