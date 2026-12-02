# ----------------------------------------------------------------------------
# Clock Constraint (100 MHz On-Board Oscillator)
# ----------------------------------------------------------------------------
set_property -dict {PACKAGE_PIN F14 IOSTANDARD LVCMOS33} [get_ports clk]
create_clock -period 10.000 -name sys_clk_pin -waveform {0.000 5.000} -add [get_ports clk]

# ----------------------------------------------------------------------------
# Data Inputs (Slide Switches)
# ----------------------------------------------------------------------------
# Input 'a[3:0]' mapped to sw[3:0]
set_property -dict {PACKAGE_PIN V2 IOSTANDARD LVCMOS33} [get_ports {a[0]}]
set_property -dict {PACKAGE_PIN U2 IOSTANDARD LVCMOS33} [get_ports {a[1]}]
set_property -dict {PACKAGE_PIN U1 IOSTANDARD LVCMOS33} [get_ports {a[2]}]
set_property -dict {PACKAGE_PIN T2 IOSTANDARD LVCMOS33} [get_ports {a[3]}]

# Input 'b[3:0]' mapped to sw[7:4]
set_property -dict {PACKAGE_PIN T1 IOSTANDARD LVCMOS33} [get_ports {b[0]}]
set_property -dict {PACKAGE_PIN R2 IOSTANDARD LVCMOS33} [get_ports {b[1]}]
set_property -dict {PACKAGE_PIN R1 IOSTANDARD LVCMOS33} [get_ports {b[2]}]
set_property -dict {PACKAGE_PIN P2 IOSTANDARD LVCMOS33} [get_ports {b[3]}]

# ----------------------------------------------------------------------------
# Control Inputs (Push Buttons)
# ----------------------------------------------------------------------------
set_property -dict {PACKAGE_PIN J2 IOSTANDARD LVCMOS33} [get_ports cin]        ; # btn[0]
set_property -dict {PACKAGE_PIN J1 IOSTANDARD LVCMOS33} [get_ports rst]        ; # btn[3]

# ----------------------------------------------------------------------------
# Outputs (On-Board LEDs)
# ----------------------------------------------------------------------------
# Output 'sum[3:0]' mapped to led[3:0]
set_property -dict {PACKAGE_PIN G1 IOSTANDARD LVCMOS33} [get_ports {sum[0]}]
set_property -dict {PACKAGE_PIN G2 IOSTANDARD LVCMOS33} [get_ports {sum[1]}]
set_property -dict {PACKAGE_PIN F1 IOSTANDARD LVCMOS33} [get_ports {sum[2]}]
set_property -dict {PACKAGE_PIN F2 IOSTANDARD LVCMOS33} [get_ports {sum[3]}]

# Output carry mapped to led[4]
set_property -dict {PACKAGE_PIN E1 IOSTANDARD LVCMOS33} [get_ports cout]       ; # led[4]
