# SmartNIC Plugin Developer Kit

Plugins are custom streaming processors written in RTL, P4 or HLS, and built using
Vitis. They can be connected to the data path to provide extra functionality such
as new features, support for new protocols, or application-specific processors and
offloads.

The PDK is a toolkit to aid in the development of SmartNIC plugins. It also
contains a number of example plugins.

## Contents

### Metadata build
Plugins should store their metadata in a subdirectory `meta` of the
main plugin directory.

The PDK provides a script and headers to compile it, and a Makefile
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
make -C /path/to/pdk PLUGIN=/path/to/my/plugin xclbin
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
make -C /path/to/pdk PLUGIN=/path/to/my/plugin XCLBINUTIL=/path/to/xclbinutil xclbin
```

#### XCLBIN Helper scripts

The PDK provides some helper scripts that plugin xclbin Makefiles may
wish to use:

```
common/scripts/generate_plugin_xo.tcl
common/scripts/p4_to_ip.tcl
```

See `example_plugins/rfc781demo/Makefile` for an example of how to integrate
these into the plugin build workflow.

### Host app build
Some plugins need a host application to configure them. By convention this
should live in a subdirectory `host` of the main plugin directory.

To allow the PDK to compile the host app, it should have a Makefile which
can be included by the top-level PDK Makefile, and have a target `host`
which will compile the host application(s) into the directory specified by
${BUILD_DIR}.

To compile the host app run
```
make -C /path/to/pdk PLUGIN=/path/to/my/plugin host
```
This will build the host app and place it in `/path/to/my/plugin/build/`

For an example see
```
example_plugins/rfc781demo/host/Makefile
```
