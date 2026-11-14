module int8_multiplier_tb;
reg signed[7:0]a;
reg signed[7:0]b;
wire signed[15:0]product;
reg signed[15:0]expected_product;

int8_multiplier dut(.a(a),.b(b),.product(product));
task check_result;
begin
#1;
if(product===expected_product)
$display("PASS: a=%d,b=%d,product=%d",a,b,product);
else
$display("FAIL: a=%d, b=%d, expected=%d, got=%d",a, b, expected_product, product);
end
endtask
initial
begin
$dumpfile("int8_multiplier.vcd");
$dumpvars(0,int8_multiplier_tb);

a=0;
b=0;
expected_product=0;

$monitor("time=%0t,a=%d,b=%d,product=%d",$time,a,b,product);


        #5;
        a = 5;
        b = 36;
        expected_product = 180;
        check_result;

        // Test 2
        #10;
        a = -23;
        b = 23;
        expected_product = -529;
        check_result;

        // Test 3
        #10;
        a = -5;
        b = -32;
        expected_product = 160;
        check_result;

        // Test 4
        #10;
        a = 127;
        b = 127;
        expected_product = 16129;
        check_result;

        // Test 5
        #10;
        a = -128;
        b = 127;
        expected_product = -16256;
        check_result;

        // Test 6
        #10;
        a = -128;
        b = -128;
        expected_product = 16384;
        check_result;
#5;
$finish;
end
endmodule
