`timescale 1ns / 1ps

module tb_1();
reg clk, rst;
reg [7:0] a, b;
reg cin0, cin1, simd_mode;
wire [7:0] sum;
wire cout0, cout1;

simd simd_dut(clk, rst, a, b, cin0, cin1, simd_mode, sum, cout0, cout1);

always #5 clk = ~clk;

initial begin
    clk       = 1'b0;
    rst       = 1'b1;
    simd_mode = 1'b0;
    a         = 8'h00;
    b         = 8'h00;
    cin0      = 1'b0;
    cin1      = 1'b0;

    // --- MODE 0: Single 8-bit Adder ---
    //All zeros
    #10 rst = 1'b0;
    simd_mode = 1'b0; a = 8'h00; b = 8'h00; cin0 = 1'b0; cin1 = 1'b0;

    #20 a = 8'h12; b = 8'h34; cin0 = 1'b0; cin1 = 1'b0;

    #20 a = 8'h0F; b = 8'h01; cin0 = 1'b0; cin1 = 1'b0;

    //Verify cin1 is ignored in 8-bit mode
    #20 a = 8'h05; b = 8'h02; cin0 = 1'b0; cin1 = 1'b1;

    //Full 8-bit carry chain from cin0 to cout1
    #20 a = 8'hFF; b = 8'h00; cin0 = 1'b1; cin1 = 1'b0;

    #20 a = 8'hFF; b = 8'hFF; cin0 = 1'b1; cin1 = 1'b0;

    // lower overflow must NOT affect upper
    #20 simd_mode = 1'b1; a = 8'h0F; b = 8'h01; cin0 = 1'b0; cin1 = 1'b0;
    
    #20 a = 8'h05; b = 8'h02; cin0 = 1'b0; cin1 = 1'b1;
    
    #20 a = 8'hFF; b = 8'hFF; cin0 = 1'b1; cin1 = 1'b1;

    // Mode 1 -> Mode 0 while same data
    #20 simd_mode = 1'b1; a = 8'h0F; b = 8'h01; cin0 = 1'b0; cin1 = 1'b0;
    #20 simd_mode = 1'b0;

    // mid-operation reset
    #20 rst = 1'b1;
    #20 rst = 1'b0;

    #20 $finish;
end

endmodule
