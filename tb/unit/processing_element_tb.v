module processing_element_tb;
reg clk,rst,en;
reg signed [7:0]a_in,b_in;
wire signed [7:0]a_out,b_out;
wire signed [31:0]acc;

processing_element dut(.clk(clk),.rst(rst),.en(en),.a_in(a_in),.b_in(b_in),.a_out(a_out),.b_out(b_out),.acc(acc));
initial clk=0;
always #5 clk=~clk;
task check_outputs;
input signed[31:0] expected_acc;
input signed[7:0] expected_a;
input signed[7:0] expected_b;
begin
if(acc!== expected_acc || a_out!== expected_a || b_out!== expected_b) begin
$display("FAIL at time %0t",$time);
$display("acc=%0d,a_out=%0d, b_out=%0d",acc,a_out,b_out);
$display("Expected acc=%0d, expected a=%0d, expected b=%0d", expected_acc, expected_a, expected_b);
$fatal;
end

else begin
$display("PASS at time %0t",$time);
$display("acc=%0d,a_out=%0d, b_out=%0d",acc,a_out,b_out);
end
end
endtask
initial
begin
$dumpfile("processing_element.vcd");
$dumpvars(0,processing_element_tb);


rst=1;
en=0;
a_in=0;
b_in=0;

@(posedge clk);
#1;
check_outputs(0,0,0);

@(negedge clk);
rst=0;
en=1;
a_in=5;
b_in=4;

@(posedge clk);
#1;
check_outputs(20,5,4);

@(negedge clk);
a_in=3;
b_in=6;

@(posedge clk);
#1;
check_outputs(38,3,6);

@(negedge clk);
en=0;
a_in=7;
b_in=2;

@(posedge clk);
#1;
check_outputs(38,3,6);

@(negedge clk);
en=1;
a_in=-5;
b_in=4;

@(posedge clk);
#1;
check_outputs(18,-5,4);

@(negedge clk);
rst=1;
en=0;

@(posedge clk);
#1;
check_outputs(0,0,0);

$display("All test passed:");
$finish;
end
endmodule

