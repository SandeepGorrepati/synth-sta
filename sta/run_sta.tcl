# OpenSTA script — real static timing analysis on the synthesized netlist.
# Usage:  sta -no_init -f sta/run_sta.tcl
# Point LIB at a real Liberty: the Sky130 .lib from your OpenLane install
# (you already use Sky130 in your RTL-to-GDSII project), or syn/tiny.lib.
set LIB  $::env(LIB)            ;# e.g. .../sky130_fd_sc_hd__tt_025C_1v80.lib
set NET  syn/alu8_netlist.v
read_liberty $LIB
read_verilog $NET
link_design alu8
read_sdc sta/alu8.sdc
report_checks -path_delay max -fields {slew cap input nets fanout} -digits 3
report_wns
report_tns
report_check_types -max_slew -max_capacitance
