`timescale 1ns/1ps
module processing_element(input clk,rst,en, input signed[7:0]a_in,b_in, output reg signed[7:0]a_out,b_out, output wire signed[31:0]acc);
mac_unit mac_inst(.clk(clk),.rst(rst),.en(en),.a(a_in),.b(b_in),.acc(acc));
always @(posedge clk) begin
if (rst) begin
a_out<=8'sb0;
b_out<=8'sb0;
end
else if (en) begin
a_out<=a_in;
b_out<=b_in;
end
end
endmodule