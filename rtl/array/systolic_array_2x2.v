
`timescale 1ns/1ps

module systolic_array_2x2(
    input clk,
    input rst,
    input en,

    input signed [7:0] a_row0,
    input signed [7:0] a_row1,
    input signed [7:0] b_col0,
    input signed [7:0] b_col1,

    output wire signed [31:0] c00,
    output wire signed [31:0] c01,
    output wire signed [31:0] c10,
    output wire signed [31:0] c11
);

wire signed [7:0] a_row0_skewed;
wire signed [7:0] a_row1_skewed;
wire signed [7:0] b_col0_skewed;
wire signed [7:0] b_col1_skewed;

wire signed [7:0] a00_to_01;
wire signed [7:0] a10_to_11;
wire signed [7:0] b00_to_10;
wire signed [7:0] b01_to_11;

skew_buffer_2x2 skew_inst(
    .clk(clk),
    .rst(rst),

    .a_row0_in(a_row0),
    .a_row1_in(a_row1),
    .b_col0_in(b_col0),
    .b_col1_in(b_col1),

    .a_row0_out(a_row0_skewed),
    .a_row1_out(a_row1_skewed),
    .b_col0_out(b_col0_skewed),
    .b_col1_out(b_col1_skewed)
);

processing_element p00(
    .clk(clk),
    .rst(rst),
    .en(en),
    .a_in(a_row0_skewed),
    .b_in(b_col0_skewed),
    .a_out(a00_to_01),
    .b_out(b00_to_10),
    .acc(c00)
);

processing_element p01(
    .clk(clk),
    .rst(rst),
    .en(en),
    .a_in(a00_to_01),
    .b_in(b_col1_skewed),
    .a_out(),
    .b_out(b01_to_11),
    .acc(c01)
);

processing_element p10(
    .clk(clk),
    .rst(rst),
    .en(en),
    .a_in(a_row1_skewed),
    .b_in(b00_to_10),
    .a_out(a10_to_11),
    .b_out(),
    .acc(c10)
);

processing_element p11(
    .clk(clk),
    .rst(rst),
    .en(en),
    .a_in(a10_to_11),
    .b_in(b01_to_11),
    .a_out(),
    .b_out(),
    .acc(c11)
);

endmodule
