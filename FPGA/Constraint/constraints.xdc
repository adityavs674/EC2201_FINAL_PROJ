# ----------------------------------------------------------------------------
# Internal Clock Constraint (100 MHz On-Board Oscillator -> Internal Clock Tree)
# ----------------------------------------------------------------------------
set_property -dict {PACKAGE_PIN F14 IOSTANDARD LVCMOS33} [get_ports clk]
create_clock -period 10.000 -name sys_clk_pin -waveform {0.000 5.000} -add [get_ports clk]

# ----------------------------------------------------------------------------
# Data Inputs (Slide Switches)
# ----------------------------------------------------------------------------
# Input 'a[7:0]' mapped to sw[7:0]
set_property -dict {PACKAGE_PIN V2 IOSTANDARD LVCMOS33} [get_ports {a[0]}]
set_property -dict {PACKAGE_PIN U2 IOSTANDARD LVCMOS33} [get_ports {a[1]}]
set_property -dict {PACKAGE_PIN U1 IOSTANDARD LVCMOS33} [get_ports {a[2]}]
set_property -dict {PACKAGE_PIN T2 IOSTANDARD LVCMOS33} [get_ports {a[3]}]
set_property -dict {PACKAGE_PIN T1 IOSTANDARD LVCMOS33} [get_ports {a[4]}]
set_property -dict {PACKAGE_PIN R2 IOSTANDARD LVCMOS33} [get_ports {a[5]}]
set_property -dict {PACKAGE_PIN R1 IOSTANDARD LVCMOS33} [get_ports {a[6]}]
set_property -dict {PACKAGE_PIN P2 IOSTANDARD LVCMOS33} [get_ports {a[7]}]

# Input 'b[7:0]' mapped to sw[15:8]
set_property -dict {PACKAGE_PIN P1 IOSTANDARD LVCMOS33} [get_ports {b[0]}]
set_property -dict {PACKAGE_PIN N2 IOSTANDARD LVCMOS33} [get_ports {b[1]}]
set_property -dict {PACKAGE_PIN N1 IOSTANDARD LVCMOS33} [get_ports {b[2]}]
set_property -dict {PACKAGE_PIN M2 IOSTANDARD LVCMOS33} [get_ports {b[3]}]
set_property -dict {PACKAGE_PIN M1 IOSTANDARD LVCMOS33} [get_ports {b[4]}]
set_property -dict {PACKAGE_PIN L1 IOSTANDARD LVCMOS33} [get_ports {b[5]}]
set_property -dict {PACKAGE_PIN K2 IOSTANDARD LVCMOS33} [get_ports {b[6]}]
set_property -dict {PACKAGE_PIN K1 IOSTANDARD LVCMOS33} [get_ports {b[7]}]

# ----------------------------------------------------------------------------
# Control Inputs (Push Buttons)
# ----------------------------------------------------------------------------
set_property -dict {PACKAGE_PIN J2 IOSTANDARD LVCMOS33} [get_ports {cin0}]      ; # btn[0]
set_property -dict {PACKAGE_PIN J5 IOSTANDARD LVCMOS33} [get_ports {cin1}]      ; # btn[1]
set_property -dict {PACKAGE_PIN H2 IOSTANDARD LVCMOS33} [get_ports {simd_mode}] ; # btn[2]
set_property -dict {PACKAGE_PIN J1 IOSTANDARD LVCMOS33} [get_ports {rst}]       ; # btn[3]

# ----------------------------------------------------------------------------
# Outputs (On-Board LEDs)
# ----------------------------------------------------------------------------
# Output 'sum[7:0]' mapped to led[7:0]
set_property -dict {PACKAGE_PIN G1 IOSTANDARD LVCMOS33} [get_ports {sum[0]}]
set_property -dict {PACKAGE_PIN G2 IOSTANDARD LVCMOS33} [get_ports {sum[1]}]
set_property -dict {PACKAGE_PIN F1 IOSTANDARD LVCMOS33} [get_ports {sum[2]}]
set_property -dict {PACKAGE_PIN F2 IOSTANDARD LVCMOS33} [get_ports {sum[3]}]
set_property -dict {PACKAGE_PIN E1 IOSTANDARD LVCMOS33} [get_ports {sum[4]}]
set_property -dict {PACKAGE_PIN E2 IOSTANDARD LVCMOS33} [get_ports {sum[5]}]
set_property -dict {PACKAGE_PIN E3 IOSTANDARD LVCMOS33} [get_ports {sum[6]}]
set_property -dict {PACKAGE_PIN E5 IOSTANDARD LVCMOS33} [get_ports {sum[7]}]

# Output carries mapped to led[9:8]
set_property -dict {PACKAGE_PIN E6 IOSTANDARD LVCMOS33} [get_ports {cout0}]     ; # led[8]
set_property -dict {PACKAGE_PIN C3 IOSTANDARD LVCMOS33} [get_ports {cout1}]     ; # led[9]

# ----------------------------------------------------------------------------
# Mirrored Outputs (PMOD Headers for Oscilloscope Probing)
# ----------------------------------------------------------------------------
# Output 'sum_pmod[7:0]' mapped to PMOD A (JA1_P through JA4_N)
set_property -dict {PACKAGE_PIN B13 IOSTANDARD LVCMOS33} [get_ports {sum_pmod[0]}] ; # JA1_P
set_property -dict {PACKAGE_PIN A13 IOSTANDARD LVCMOS33} [get_ports {sum_pmod[1]}] ; # JA1_N
set_property -dict {PACKAGE_PIN B14 IOSTANDARD LVCMOS33} [get_ports {sum_pmod[2]}] ; # JA2_P
set_property -dict {PACKAGE_PIN A14 IOSTANDARD LVCMOS33} [get_ports {sum_pmod[3]}] ; # JA2_N
set_property -dict {PACKAGE_PIN E12 IOSTANDARD LVCMOS33} [get_ports {sum_pmod[4]}] ; # JA3_P
set_property -dict {PACKAGE_PIN D12 IOSTANDARD LVCMOS33} [get_ports {sum_pmod[5]}] ; # JA3_N
set_property -dict {PACKAGE_PIN C13 IOSTANDARD LVCMOS33} [get_ports {sum_pmod[6]}] ; # JA4_P
set_property -dict {PACKAGE_PIN C14 IOSTANDARD LVCMOS33} [get_ports {sum_pmod[7]}] ; # JA4_N

# Output carries mapped to PMOD B (JB1_P, JB1_N)
set_property -dict {PACKAGE_PIN B15 IOSTANDARD LVCMOS33} [get_ports {cout0_pmod}]  ; # JB1_P
set_property -dict {PACKAGE_PIN A15 IOSTANDARD LVCMOS33} [get_ports {cout1_pmod}]  ; # JB1_N
