`timescale 1ns/1ps
module skew_buffer_2x2(
    input clk,
    input rst,

    input signed [7:0] a_row0_in,
    input signed [7:0] a_row1_in,
    input signed [7:0] b_col0_in,
    input signed [7:0] b_col1_in,

    output wire signed [7:0] a_row0_out,
    output wire signed [7:0] a_row1_out,
    output wire signed [7:0] b_col0_out,
    output wire signed [7:0] b_col1_out
);

reg signed [7:0] a_row1_delay;
reg signed [7:0] b_col1_delay;

assign a_row0_out = a_row0_in;
assign b_col0_out = b_col0_in;

assign a_row1_out = a_row1_delay;
assign b_col1_out = b_col1_delay;

always @(posedge clk) begin
    if (rst) begin
        a_row1_delay <= 8'sd0;
        b_col1_delay <= 8'sd0;
    end
    else begin
        a_row1_delay <= a_row1_in;
        b_col1_delay <= b_col1_in;
    end
end

endmodule
