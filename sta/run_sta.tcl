set LIB $::env(LIB)
set NET build/alu8_mapped.v
read_liberty $LIB
read_verilog $NET
link_design alu8
read_sdc sta/alu8.sdc
report_checks -path_delay max -fields {slew cap input nets fanout} -digits 3
report_wns
report_tns
check_setup
report_check_types -max_transition -all_violators
