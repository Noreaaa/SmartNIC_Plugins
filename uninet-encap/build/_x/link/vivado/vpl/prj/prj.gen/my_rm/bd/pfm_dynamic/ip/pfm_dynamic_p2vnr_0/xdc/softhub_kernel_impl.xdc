# This is a generated file. Use and modify at your own risk.
################################################################################

# Can create some fake clocks for testing OOC sync, note clk_slice and axil_aclk are the same clock
#create_clock -period 4.000 [get_ports clk_slice]
#create_clock -period 2.500 [get_ports clk_plugin]
#create_clock -period 4.000 [get_ports axil_aclk]

#Set max delays for cdc paths in register map
set_max_delay -to [get_pins -hier -filter {NAME=~*/reg_rd_dat_reg[*]/D}] 4.0
