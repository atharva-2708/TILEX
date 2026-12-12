`timescale 1ns/1ps


module systolic_array_2x2_tb;

reg clk;
reg rst;
reg en;

reg signed [7:0] a_row0;
reg signed [7:0] a_row1;
reg signed [7:0] b_col0;
reg signed [7:0] b_col1;

wire signed [31:0] c00;
wire signed [31:0] c01;
wire signed [31:0] c10;
wire signed [31:0] c11;

systolic_array_2x2 dut(
.clk(clk),
.rst(rst),
.en(en),

.a_row0(a_row0),
.a_row1(a_row1),
.b_col0(b_col0),
.b_col1(b_col1),

.c00(c00),
.c01(c01),
.c10(c10),
.c11(c11)
);

initial begin
clk = 0;
forever #5 clk = ~clk;
end

initial begin
$dumpfile("systolic_array_2x2.vcd");
$dumpvars(0, systolic_array_2x2_tb);

rst = 1;
en = 1;

a_row0 = 0;
a_row1 = 0;
b_col0 = 0;
b_col1 = 0;

@(posedge clk);
#1;

if (c00 !== 32'sd0 ||
c01 !== 32'sd0 ||
c10 !== 32'sd0 ||
c11 !== 32'sd0)
$fatal(1, "FAIL: Reset");

$display("PASS: Reset");

@(negedge clk);
rst = 0;

a_row0 = 8'sd1;
a_row1 = 8'sd3;
b_col0 = 8'sd5;
b_col1 = 8'sd6;

@(posedge clk);
#1;

@(negedge clk);

a_row0 = 8'sd2;
a_row1 = 8'sd4;
b_col0 = 8'sd7;
b_col1 = 8'sd8;

@(posedge clk);
#1;

@(negedge clk);

a_row0 = 0;
a_row1 = 0;
b_col0 = 0;
b_col1 = 0;

@(posedge clk);
#1;

@(negedge clk);

a_row0 = 0;
a_row1 = 0;
b_col0 = 0;
b_col1 = 0;

@(posedge clk);
#1;

if (c00 !== 32'sd19 ||
c01 !== 32'sd22 ||
c10 !== 32'sd43 ||
c11 !== 32'sd50)
$fatal(1, "FAIL: Matrix multiplication");

$display("PASS: C00 = %0d", c00);
$display("PASS: C01 = %0d", c01);
$display("PASS: C10 = %0d", c10);
$display("PASS: C11 = %0d", c11);

$display("MATRIX MULTIPLICATION PASSED!");

$finish;
end

endmodule