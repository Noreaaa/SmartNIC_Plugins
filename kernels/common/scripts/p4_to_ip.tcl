# SPDX-License-Identifier: Apache-2.0
# X-SPDX-Copyright-Text: (c) Copyright 2021 Xilinx, Inc.


set p4_file [lindex $argv 0]
set projPart [lindex $argv 1]

if {$argc != 2} {
	puts "ERROR: Please pass in p4 file and device part when calling this script. -tclargs <path to file> <device name>"
	exit 1
}
if {[file isfile $p4_file] != 1} {
	puts "ERROR: Unable to find file -- $p4_file"
	exit 1
}
set ip_name [file rootname [file tail $p4_file]]
set output_dir [file dirname $p4_file]

# Create new package ip project and generate packaged ip
create_project -force ${ip_name}_pkg_ip $output_dir/${ip_name}_pkg_ip -part $projPart

# Generate SDNet IP
dict set config CONFIG.P4_FILE [file normalize $p4_file]
dict set config CONFIG.PLUGIN_MODE true
create_ip -name vitis_net_p4 -vendor xilinx.com -library ip -version 1.0 -module_name ${ip_name}
set_property -dict $config [get_ips ${ip_name}]
generate_target all [get_files ${ip_name}.xci]

# Copy to output dir
file delete -force $output_dir/${ip_name}
file copy -force $output_dir/${ip_name}_pkg_ip/${ip_name}_pkg_ip.srcs/sources_1/ip/${ip_name} $output_dir
file copy -force {*}[glob $output_dir/${ip_name}_pkg_ip/${ip_name}_pkg_ip.gen/sources_1/ip/${ip_name}/*] $output_dir/${ip_name}/

#Cleanup folder
close_project
file delete -force $output_dir/${ip_name}_pkg_ip
file delete -force vivado.log
file delete -force vivado.jou
