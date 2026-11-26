module systolic_array_2x2(input clk,rst,en, input signed[7:0]a_row0, input signed[7:0]a_row1, input signed[7:0]b_col0, input signed[7:0]b_col1, output wire signed[31:0]c00, output wire signed[31:0]c01, output wire signed[31:0]c10, output wire signed[31:0]c11);
wire signed[7:0]a00_to_01;
wire signed[7:0]a10_to_11;
wire signed[7:0]b00_to_10;
wire signed[7:0]b01_to_11;

processing_element p00(.clk(clk),.rst(rst),.en(en),.a_in(a_row0),.b_in(b_col0),.a_out(a00_to_01),.b_out(b00_to_10),.acc(c00));
processing_element p01(.clk(clk),.rst(rst),.en(en),.a_in(a00_to_01),.b_in(b_col1),.a_out(),.b_out(b01_to_11),.acc(c01));
processing_element p10(.clk(clk),.rst(rst),.en(en),.a_in(a_row1),.b_in(b00_to_10),.a_out(a10_to_11),.b_out(),.acc(c10));
processing_element p11(.clk(clk),.rst(rst),.en(en),.a_in(a10_to_11),.b_in(b01_to_11),.a_out(),.b_out(),.acc(c11));
endmodule
