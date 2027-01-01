# ####################################################################

#  Created by Genus(TM) Synthesis Solution 21.14-s082_1 on Sat Nov 14 14:45:22 IST 2026

# ####################################################################

set sdc_version 2.0

set_units -capacitance 1000fF
set_units -time 1000ps

# Set the current design
current_design alu_8bit

create_clock -name "virtual_clk" -period 10.0 -waveform {0.0 5.0} 
set_clock_transition 0.1 [get_clocks virtual_clk]
set_clock_gating_check -setup 0.0 
set_input_delay -clock [get_clocks virtual_clk] -add_delay -max 1.0 [get_ports {A[7]}]
set_input_delay -clock [get_clocks virtual_clk] -add_delay -max 1.0 [get_ports {A[6]}]
set_input_delay -clock [get_clocks virtual_clk] -add_delay -max 1.0 [get_ports {A[5]}]
set_input_delay -clock [get_clocks virtual_clk] -add_delay -max 1.0 [get_ports {A[4]}]
set_input_delay -clock [get_clocks virtual_clk] -add_delay -max 1.0 [get_ports {A[3]}]
set_input_delay -clock [get_clocks virtual_clk] -add_delay -max 1.0 [get_ports {A[2]}]
set_input_delay -clock [get_clocks virtual_clk] -add_delay -max 1.0 [get_ports {A[1]}]
set_input_delay -clock [get_clocks virtual_clk] -add_delay -max 1.0 [get_ports {A[0]}]
set_input_delay -clock [get_clocks virtual_clk] -add_delay -max 1.0 [get_ports {B[7]}]
set_input_delay -clock [get_clocks virtual_clk] -add_delay -max 1.0 [get_ports {B[6]}]
set_input_delay -clock [get_clocks virtual_clk] -add_delay -max 1.0 [get_ports {B[5]}]
set_input_delay -clock [get_clocks virtual_clk] -add_delay -max 1.0 [get_ports {B[4]}]
set_input_delay -clock [get_clocks virtual_clk] -add_delay -max 1.0 [get_ports {B[3]}]
set_input_delay -clock [get_clocks virtual_clk] -add_delay -max 1.0 [get_ports {B[2]}]
set_input_delay -clock [get_clocks virtual_clk] -add_delay -max 1.0 [get_ports {B[1]}]
set_input_delay -clock [get_clocks virtual_clk] -add_delay -max 1.0 [get_ports {B[0]}]
set_input_delay -clock [get_clocks virtual_clk] -add_delay -max 1.0 [get_ports {opcode[2]}]
set_input_delay -clock [get_clocks virtual_clk] -add_delay -max 1.0 [get_ports {opcode[1]}]
set_input_delay -clock [get_clocks virtual_clk] -add_delay -max 1.0 [get_ports {opcode[0]}]
set_output_delay -clock [get_clocks virtual_clk] -add_delay -max 1.0 [get_ports {Out[7]}]
set_output_delay -clock [get_clocks virtual_clk] -add_delay -max 1.0 [get_ports {Out[6]}]
set_output_delay -clock [get_clocks virtual_clk] -add_delay -max 1.0 [get_ports {Out[5]}]
set_output_delay -clock [get_clocks virtual_clk] -add_delay -max 1.0 [get_ports {Out[4]}]
set_output_delay -clock [get_clocks virtual_clk] -add_delay -max 1.0 [get_ports {Out[3]}]
set_output_delay -clock [get_clocks virtual_clk] -add_delay -max 1.0 [get_ports {Out[2]}]
set_output_delay -clock [get_clocks virtual_clk] -add_delay -max 1.0 [get_ports {Out[1]}]
set_output_delay -clock [get_clocks virtual_clk] -add_delay -max 1.0 [get_ports {Out[0]}]
set_output_delay -clock [get_clocks virtual_clk] -add_delay -max 1.0 [get_ports Carry]
set_output_delay -clock [get_clocks virtual_clk] -add_delay -max 1.0 [get_ports Zero]
set_wire_load_mode "enclosed"
set_clock_uncertainty -setup 0.01 [get_clocks virtual_clk]
set_clock_uncertainty -hold 0.01 [get_clocks virtual_clk]
