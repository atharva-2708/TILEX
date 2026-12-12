
`timescale 1ns/1ps

module skew_buffer_2x2_tb;

reg clk, rst;

reg signed [7:0] a_row0_in, a_row1_in;
reg signed [7:0] b_col0_in, b_col1_in;

wire signed [7:0] a_row0_out, a_row1_out;
wire signed [7:0] b_col0_out, b_col1_out;

skew_buffer_2x2 dut(
    .clk(clk),
    .rst(rst),
    .a_row0_in(a_row0_in),
    .a_row1_in(a_row1_in),
    .b_col0_in(b_col0_in),
    .b_col1_in(b_col1_in),
    .a_row0_out(a_row0_out),
    .a_row1_out(a_row1_out),
    .b_col0_out(b_col0_out),
    .b_col1_out(b_col1_out)
);

initial begin
    clk = 0;
    forever #5 clk = ~clk;
end

initial begin
    $dumpfile("skew_buffer_2x2.vcd");
    $dumpvars(0, skew_buffer_2x2_tb);

    rst = 1;
    a_row0_in = 0;
    a_row1_in = 0;
    b_col0_in = 0;
    b_col1_in = 0;

    @(posedge clk);
    #1;

    if (a_row1_out !== 8'sd0 || b_col1_out !== 8'sd0)
        $fatal(1, "FAIL: Reset");

    $display("PASS: Reset");

    @(negedge clk);
    rst = 0;

    a_row0_in = 8'sd1;
    a_row1_in = 8'sd3;
    b_col0_in = 8'sd5;
    b_col1_in = 8'sd6;

    @(posedge clk);
    #1;

    if (a_row0_out !== 8'sd1 ||
        a_row1_out !== 8'sd3 ||
        b_col0_out !== 8'sd5 ||
        b_col1_out !== 8'sd6)
        $fatal(1, "FAIL: First transaction");

    $display("PASS: First transaction");

    @(negedge clk);
    a_row0_in = 8'sd2;
    a_row1_in = 8'sd4;
    b_col0_in = 8'sd7;
    b_col1_in = 8'sd8;

    @(posedge clk);
    #1;

    if (a_row0_out !== 8'sd2 ||
        a_row1_out !== 8'sd4 ||
        b_col0_out !== 8'sd7 ||
        b_col1_out !== 8'sd8)
        $fatal(1, "FAIL: Second transaction");

    $display("PASS: Second transaction");

    @(negedge clk);
    a_row0_in = 8'sd0;
    a_row1_in = 8'sd0;
    b_col0_in = 8'sd0;
    b_col1_in = 8'sd0;

    @(posedge clk);
    #1;

    if (a_row0_out !== 8'sd0 ||
        a_row1_out !== 8'sd0 ||
        b_col0_out !== 8'sd0 ||
        b_col1_out !== 8'sd0)
        $fatal(1, "FAIL: Third transaction");

    $display("PASS: Third transaction");
    $display("All skew buffer tests passed!");

    $finish;
end

endmodule
