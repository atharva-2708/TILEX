module mac_unit_tb;
reg clk,rst,en;
reg signed[7:0]a,b;
wire signed[31:0]acc;
reg signed[31:0]expected_acc;

mac_unit dut(.clk(clk),.rst(rst),.en(en),.a(a),.b(b),.acc(acc));
initial
clk=0;
always #5 clk=~clk;
task checking;
begin
@(posedge clk);
#1;
if(acc===expected_acc)
$display("PASS=time=%0t,rst=%d,en=%d,a=%d,b=%d,acc=%d",$time,rst,en,a,b,acc);
else
$display("FAIL=time=%0t,rst=%d,en=%d,a=%d,b=%d,expected_acc=%d,acc=%d",$time,rst,en,a,b,expected_acc,acc);
end
endtask

initial
begin
$dumpfile("mac_unit.vcd");
$dumpvars(0,mac_unit_tb);
rst=0; en=0; a=0; b=0; expected_acc=0;
#2; rst=1; en=1; a=10; b=3; expected_acc=0;
checking;

rst=0; en=1; a=5; b=4; expected_acc=20;
checking;

a=3; b=6; expected_acc=38;
checking;

en=0; a=5; b=7; expected_acc=38;
checking;

en=1; a=-5; b=4; expected_acc=18;
checking;

rst=1; en=1; a=50; b=3; expected_acc=0;
checking;

#10; $finish;
end
endmodule

