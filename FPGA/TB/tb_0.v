`timescale 1ns / 1ps

module tb_0();
reg [3:0] a, b;
reg cin, clk, rst;
wire [3:0] sum;
wire cout;

main four_bit_adder(clk, rst, cin, a, b, sum, cout);

always #5 clk = ~clk;

initial begin
    clk = 1'b0;
    rst = 1'b1;
    a   = 4'b0000;
    b   = 4'b0000;
    cin = 1'b0;
    #10 rst = 1'b0;
    a = 4'b0000; b = 4'b0000; cin = 1'b0;
    #20 a = 4'b0000; b = 4'b0000; cin = 1'b1;
    #20 a = 4'b0101; b = 4'b0010; cin = 1'b0;
    #20 a = 4'b0111; b = 4'b0001; cin = 1'b0;
    #20 a = 4'b1010; b = 4'b0101; cin = 1'b0;
    #20 a = 4'b1010; b = 4'b0101; cin = 1'b1;
    #20 a = 4'b1111; b = 4'b0001; cin = 1'b0;
    #20 a = 4'b1111; b = 4'b1111; cin = 1'b0;
    #20 a = 4'b1111; b = 4'b1111; cin = 1'b1;
    #20 rst = 1'b1;
    #20 rst = 1'b0;

    #20 $finish;
end

endmodule
