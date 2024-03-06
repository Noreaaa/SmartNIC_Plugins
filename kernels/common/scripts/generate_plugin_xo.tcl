# SPDX-License-Identifier: Apache-2.0
# X-SPDX-Copyright-Text: (c) Copyright 2021 Xilinx, Inc.

proc add_reg_to_ip {core axil_bus addr_block reg_name offset size desc} {
  set reg 	   [::ipx::add_register $reg_name $addr_block]
  set_property description    $desc     $reg
  set_property address_offset $offset   $reg
  set_property size           $size     $reg
  set_property slave_memory_map_ref $axil_bus [::ipx::get_bus_interfaces -of $core $axil_bus]
}

proc exclusion { lista listb } {
   set result {}

   foreach elem $lista {
      if { [lsearch -exact $listb $elem] == -1 } {
         lappend result $elem
      }
   }
   return $result
}


if {$argc != 3} {
	puts "ERROR: Please pass in path to kernel sources dir and kernel name when calling this script. -tclargs <kernel srcs dir> <kernel name> <device>"
	exit 1
}

set kernel_vendor  "xilinx.com"
set kernel_library "kernel"
set kernel_src_dir [lindex $argv 0]
set kernel_name [lindex $argv 1]
set projPart [lindex $argv 2]
set kernel_xml $kernel_src_dir/kernel.xml

# Create new package ip project and generate packaged ip
file delete -force $kernel_src_dir/component.xml
create_project -force ${kernel_name}_pkg_ip ./${kernel_name}_pkg_ip -part $projPart

#Read in local and remote files
read_verilog -quiet [glob -nocomplain $kernel_src_dir/hdl/*]
add_files -norecurse -quiet [glob -nocomplain $kernel_src_dir/ip/*/*.xci]
add_files -norecurse -quiet [glob -nocomplain $kernel_src_dir/p4/*/*.xci]

#Update top level
set_property top $kernel_name [current_fileset]
update_compile_order -fileset sources_1
update_compile_order -fileset sim_1

#Generate Package for IP
set core [::ipx::package_project -root_dir $kernel_src_dir -vendor $kernel_vendor -library $kernel_library -taxonomy "/KernelIP" -import_files -set_current false ]

#Generate xgui files and set supported familes
::ipx::create_xgui_files $core
set_property supported_families { } $core
set_property auto_family_support_level level_2 $core

#Associate ap_clk to AXIS and AXIL interfaces. Also for AXIMM if kernel has that interface as well
::ipx::associate_bus_interfaces -busif "kernel_in" -clock "ap_clk" $core
::ipx::associate_bus_interfaces -busif "kernel_out" -clock "ap_clk" $core
::ipx::associate_bus_interfaces -busif "s_axi_control" -clock "ap_clk" $core

#ap_clk is user driven and can be overriden by whatever default is set in the BD
::ipx::add_bus_parameter FREQ_HZ [::ipx::get_bus_interfaces "ap_clk" -of_objects $core]
set_property value_resolve_type user [::ipx::get_bus_parameters -of [::ipx::get_bus_interfaces "ap_clk" -of_objects $core] "FREQ_HZ"]

#Create memory map for AXIL bus
set mem_map    [::ipx::add_memory_map -quiet "s_axi_control" $core]
set addr_block [::ipx::add_address_block -quiet "reg0" $mem_map]

#Set additional properties necessary for packaged kernels
set_property xpm_libraries {XPM_CDC XPM_MEMORY XPM_FIFO} $core
set_property sdx_kernel true $core
set_property sdx_kernel_type rtl $core

#Save updated packaged ip
::ipx::update_checksums $core
::ipx::save_core $core
::ipx::unload_core $core

#Cleanup folder
close_project
file delete -force ${kernel_name}_pkg_ip
file delete -force vivado.log
file delete -force vivado.jou

##Generate XO from packaged ip
package_xo -kernel_xml $kernel_xml -xo_path $kernel_src_dir/../$kernel_name.xo -kernel_name $kernel_name -ip_directory $kernel_src_dir 
