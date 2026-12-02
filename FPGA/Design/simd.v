`timescale 1ns / 1ps

module simd(
input clk,rst,
input [7:0] a,b,
input cin0, cin1,simd_mode,
output [7:0] sum,
output cout0, cout1,
output [7:0] sum_pmod,
output cout0_pmod, cout1_pmod
    );
    wire cin0_after,cin1_after,cout0_before,cout1_before;
    wire [7:0] a_after, b_after, sum_before;
    dff dff0 (clk,rst,cin0,cin0_after);
    dff dff1 (clk,rst,cin1,cin1_after);
    dff dff2 (clk,rst,simd_mode?cout0_before:1'b0,cout0);
    dff dff3 (clk,rst,cout1_before,cout1);
    four_bit_dff reg0(clk,rst,a[3:0],a_after[3:0]);
    four_bit_dff reg1(clk,rst,a[7:4],a_after[7:4]);
    four_bit_dff reg2(clk,rst,b[3:0],b_after[3:0]);
    four_bit_dff reg3(clk,rst,b[7:4],b_after[7:4]);
    four_bit_dff reg4(clk,rst,sum_before[3:0],sum[3:0]);
    four_bit_dff reg5(clk,rst,sum_before[7:4],sum[7:4]);
    
    adder adder0(a_after[3:0],b_after[3:0],cin0_after,sum_before[3:0],cout0_before);
    adder adder1(a_after[7:4],b_after[7:4],simd_mode?cin1_after:cout0_before,sum_before[7:4],cout1_before);
    assign sum_pmod   = sum;
    assign cout0_pmod = cout0;
    assign cout1_pmod = cout1;
endmodule
