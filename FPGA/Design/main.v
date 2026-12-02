`timescale 1ns / 1ps
module main(
input clk, rst, cin,
input [3:0] a,b,
output [3:0] sum,
output cout
    );
    wire [3:0] a_after, b_after, sum_before;
    wire cin_after, cout_before;
    four_bit_dff register0(clk, rst, a, a_after);
    four_bit_dff register1(clk, rst, b, b_after);
    dff dff0(clk, rst, cin, cin_after);
    adder adder0(a_after, b_after, cin_after, sum_before, cout_before);
    four_bit_dff register2(clk, rst, sum_before, sum);  
    dff dff1(clk, rst, cout_before, cout); 
endmodule

module dff(
input clk, rst, 
input d,
output reg q
);
always@(posedge clk) begin
if (rst) q<=1'b0;
else q<=d;
end
endmodule

module four_bit_dff(
input clk, rst, 
input [3:0] d,
output reg [3:0] q
);
always@(posedge clk) begin
if (rst) q<=4'b0000;
else q<=d;
end
endmodule

module adder(
input [3:0] a,b,
input cin,
output [3:0] sum,
output cout
);
wire p0 = a[0] ^ b[0];
wire p1 = a[1] ^ b[1];
wire p2 = a[2] ^ b[2];
wire p3 = a[3] ^ b[3];
wire g0 = a[0] & b[0];
wire g1 = a[1] & b[1];
wire g2 = a[2] & b[2];
wire g3 = a[3] & b[3];

wire c1 = g0 | p0 & cin;
wire c2 = g1 | p1 & g0 | p1 & p0 & cin;
wire c3 = g2 | p2 & g1 | p2 & p1 & g0 | p2 & p1 & p0 & cin;
wire c4 = g3 | p3 & g2 | p3 & p2 & g1 | p3 & p2 & p1 & g0 | p3 & p2 & p1 & p0 & cin;

assign sum[0] = p0 ^ cin;
assign sum[1] = p1 ^ c1;
assign sum[2] = p2 ^ c2;
assign sum[3] = p3 ^ c3;
assign cout = c4;
endmodule


module adder_behav(
input [3:0] a,b,
input cin,
output [3:0] sum,
output cout
); 
assign {cout,sum} = a + b + cin;
endmodule
