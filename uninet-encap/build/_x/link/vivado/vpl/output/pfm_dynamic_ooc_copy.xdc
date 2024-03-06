################################################################################

# This XDC is used only for OOC mode of synthesis, implementation
# This constraints file contains default clock frequencies to be used during
# out-of-context flows such as OOC Synthesis and Hierarchical Designs.
# This constraints file is not used in normal top-down synthesis (default flow
# of Vivado)
################################################################################
create_clock -name clkwiz_kernel_clk_out1 -period 4 [get_ports clkwiz_kernel_clk_out1]
create_clock -name ddr0_clk -period 3.333 [get_ports ddr0_clk]
create_clock -name plugin_axil_aclk -period 20 [get_ports plugin_axil_aclk]
create_clock -name slice_clk -period 4 [get_ports slice_clk]
create_clock -name m0_bscan_drck -period 10 [get_ports m0_bscan_drck]
create_clock -name m0_bscan_tck -period 10 [get_ports m0_bscan_tck]
create_clock -name m0_bscan_update -period 10 [get_ports m0_bscan_update]

################################################################################