#12 MHz clk
set_property PACKAGE_PIN L17 [get_ports clk]
set_property IOSTANDARD LVCMOS33 [get_ports clk]
create_clock -name sys_clk -period 83.333 [get_ports clk]

#rst btn
set_property PACKAGE_PIN A18 [get_ports btn]
set_property IOSTANDARD LVCMOS33 [get_ports btn]

#led
set_property PACKAGE_PIN A17 [get_ports led]
set_property IOSTANDARD LVCMOS33 [get_ports led]

#configuration voltage
set_property CFGBVS VCCO [current_design]
set_property CONFIG_VOLTAGE 3.3 [current_design]

#pwm waveform output pin 1
set_property PACKAGE_PIN M3 [get_ports pwm_out]
set_property IOSTANDARD LVCMOS33 [get_ports pwm_out]