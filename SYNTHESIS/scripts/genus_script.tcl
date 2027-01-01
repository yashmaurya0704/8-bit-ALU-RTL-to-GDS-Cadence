# Cadence Genus synthesis script for alu_8bit
# Set ALU_LIB_DIR to the directory containing slow_vdd1v0_basicCells.lib.

if {![info exists ::env(ALU_LIB_DIR)]} {
    error "Please set ALU_LIB_DIR to the directory containing slow_vdd1v0_basicCells.lib"
}

set script_dir [file dirname [file normalize [info script]]]
set repo_root [file normalize [file join $script_dir ../..]]
set rtl_dir [file join $repo_root RTL]
set constraints_file [file join $repo_root CONSTRAINTS constraints_top.sdc]
set reports_dir [file join $repo_root SYNTHESIS reports]
set netlist_dir [file join $repo_root SYNTHESIS netlist]

set_db init_lib_search_path $::env(ALU_LIB_DIR)
set_db init_hdl_search_path $rtl_dir
file mkdir $reports_dir
file mkdir $netlist_dir

read_libs slow_vdd1v0_basicCells.lib
read_hdl [file join $rtl_dir alu.v]
elaborate alu_8bit
read_sdc $constraints_file

set_db syn_generic_effort medium
set_db syn_map_effort medium
set_db syn_opt_effort medium

syn_generic
syn_map
syn_opt

report_area  > [file join $reports_dir report_area.rpt]
report_power > [file join $reports_dir report_power.rpt]
report_timing > [file join $reports_dir report_timing.rpt]
report_qor    > [file join $reports_dir report_qor.rpt]
write_hdl > [file join $netlist_dir alu_netlist.v]
write_sdc > [file join $netlist_dir alu_sdc.sdc]
write_sdf -timescale ns -nonegchecks -recrem split -edges check_edge > [file join $netlist_dir alu_delays.sdf]
