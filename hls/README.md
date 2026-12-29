# SN1000 HLS build and deployment

Run the following commands from the repository root on Linux. The original plugins target the Vitis 2020.2 SN1000 PDK. Use a matching platform release, v++, xclbinutil, Python 3, Clang with BPF support and llvm-objcopy. Select VXLAN_parser, ctr_unified or vxlan_ctr under hls/plugins.

    export XPFM_FILE=/absolute/path/to/platform.xpfm
    make PLUGIN=hls/plugins/vxlan_ctr xclbin

The plugin Makefile compiles and links the raw XCLBIN. The root Makefile invokes the [metadata compiler](common/scripts/xnice-metadata-compile.py) and embeds the SMARTNIC section. Output files are under the selected plugin's build directory. To check the combined metadata separately, run the following command.

    make PLUGIN=hls/plugins/vxlan_ctr meta

Standalone plugins may need the platform-generated softhubs.json before metadata generation. Shared [XO helper scripts](common/scripts/) and [PDK headers](common/include/) are in this directory. The new [combined plugin](plugins/vxlan_ctr/) still needs platform validation. Verify register configuration, extension routing and platform compatibility before enabling any plugin. The commands below affect live traffic.

## Program the board

Use the PDK administration tool on the configured host. Replace the interface and image path below with the intended SN1000 interface and validated XCLBIN. Check the current routing before disabling extensions. Keep traffic quiescent until configuration is complete.

    interface="YOUR_INTERFACE"
    xnpradmin ioctl="$interface" status plugin
    xnpradmin ioctl="$interface" disable all
    xnpradmin ioctl="$interface" program YOUR_PLUGIN.xclbin

After provisioning the plugin, enable the intended extensions. The following command enables all loaded extensions.

    xnpradmin ioctl="$interface" enable all
