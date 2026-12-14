# Example timing constraints for OpenSTA
create_clock -name clk -period 2.0 [get_ports clk]   ;# 500 MHz target
set_input_delay  0.3 -clock clk [get_ports {a[*] b[*] op[*] rstn}]
set_output_delay 0.3 -clock clk [all_outputs]
