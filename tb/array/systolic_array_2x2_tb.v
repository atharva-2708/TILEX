module systolic_array_2x2_tb;
reg clk,rst,en;
reg signed[7:0]a_row0,a_row1,b_col0,b_col1;
wire signed[31:0]c00,c01,c10,c11;
systolic_array_2x2 dut(.clk(clk),.rst(rst),.en(en),.a_row0(a_row0),.a_row1(a_row1),.b_col0(b_col0),.b_col1(b_col1),.c00(c00),.c01(c01),.c10(c10),.c11(c11));

initial begin
    clk=0;
    forever #5 clk=~clk;
end
initial begin

        
        $dumpfile("systolic_array_2x2.vcd");
        $dumpvars(0, systolic_array_2x2_tb);

        
        rst = 1;
        en = 0;

        a_row0 = 0;
        a_row1 = 0;
        b_col0 = 0;
        b_col1 = 0;


        
        @(posedge clk);
        #1;
        rst = 0;
        en = 1;


        
        @(negedge clk);
        a_row0 = 8'sd1;
        a_row1 = 8'sd0;
        b_col0 = 8'sd5;
        b_col1 = 8'sd0;


        
        @(negedge clk);
        a_row0 = 8'sd2;
        a_row1 = 8'sd3;
        b_col0 = 8'sd7;
        b_col1 = 8'sd6;


        
        @(negedge clk);
        a_row0 = 8'sd0;
        a_row1 = 8'sd4;
        b_col0 = 8'sd0;
        b_col1 = 8'sd8;


        
        @(negedge clk);
        a_row0 = 8'sd0;
        a_row1 = 8'sd0;
        b_col0 = 8'sd0;
        b_col1 = 8'sd0;


        
        @(posedge clk);
        #1;


        

        $display("--------------------------------");
        $display("TILEX 2x2 Systolic Array Results");
        $display("--------------------------------");

        $display("C00 = %0d", c00);
        $display("C01 = %0d", c01);
        $display("C10 = %0d", c10);
        $display("C11 = %0d", c11);


       

        if (c00 === 32'sd19 &&
            c01 === 32'sd22 &&
            c10 === 32'sd43 &&
            c11 === 32'sd50) begin

            $display("--------------------------------");
            $display("PASS: Matrix multiplication successful!");
            $display("--------------------------------");

        end
        else begin

            $display("--------------------------------");
            $display("FAIL: Incorrect matrix multiplication!");
            $display("--------------------------------");

            $display("Expected: 19, 22, 43, 50");
            $display("Actual:   %0d, %0d, %0d, %0d",
                     c00, c01, c10, c11);

            $fatal(1, "TILEX systolic array test failed");

        end

        $finish;

    end

endmodule