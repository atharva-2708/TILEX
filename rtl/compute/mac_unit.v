`timescale 1ns/1ps
module mac_unit(input clk,rst,en, input signed[7:0]a, input signed[7:0]b, output reg signed[31:0]acc);
wire signed[31:0]product;
assign product=a*b;
always @(posedge clk) begin
if (rst) 
acc<=32'sd0;
else if (en)
acc<=acc+product;

end 
endmodule
