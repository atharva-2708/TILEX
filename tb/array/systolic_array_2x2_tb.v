`timescale 1ns/1ps

module systolic_array_2x2_tb;

    reg clk;
    reg rst;
    reg en;

    reg signed [7:0] a_row0;
    reg signed [7:0] a_row1;
    reg signed [7:0] b_col0;
    reg signed [7:0] b_col1;

    wire signed [31:0] c00;
    wire signed [31:0] c01;
    wire signed [31:0] c10;
    wire signed [31:0] c11;

    systolic_array_2x2 dut (
        .clk(clk),
        .rst(rst),
        .en(en),
        .a_row0(a_row0),
        .a_row1(a_row1),
        .b_col0(b_col0),
        .b_col1(b_col1),
        .c00(c00),
        .c01(c01),
        .c10(c10),
        .c11(c11)
    );

    always #5 clk = ~clk;

    task run_test;
        input integer test_number;
        input signed [7:0] a00, a01, a10, a11;
        input signed [7:0] b00, b01, b10, b11;
        input signed [31:0] expected00;
        input signed [31:0] expected01;
        input signed [31:0] expected10;
        input signed [31:0] expected11;

        begin
            @(negedge clk);
            rst = 1;
            en = 1;

            a_row0 = 0;
            a_row1 = 0;
            b_col0 = 0;
            b_col1 = 0;

            @(posedge clk);
            #1;

            @(negedge clk);
            rst = 0;

            a_row0 = a00;
            a_row1 = a10;
            b_col0 = b00;
            b_col1 = b01;

            @(posedge clk);
            #1;

            @(negedge clk);

            a_row0 = a01;
            a_row1 = a11;
            b_col0 = b10;
            b_col1 = b11;

            @(posedge clk);
            #1;

            @(negedge clk);

            a_row0 = 0;
            a_row1 = 0;
            b_col0 = 0;
            b_col1 = 0;

            @(posedge clk);
            #1;

            @(negedge clk);

            a_row0 = 0;
            a_row1 = 0;
            b_col0 = 0;
            b_col1 = 0;

            @(posedge clk);
            #1;

            if ((c00 !== expected00) ||
                (c01 !== expected01) ||
                (c10 !== expected10) ||
                (c11 !== expected11)) begin

                $display("FAIL: Test %0d", test_number);

                $display("Expected: %0d %0d %0d %0d",
                         expected00, expected01,
                         expected10, expected11);

                $display("Actual:   %0d %0d %0d %0d",
                         c00, c01, c10, c11);

                $fatal(1, "Matrix multiplication failed!");

            end
            else begin

                $display("PASS: Test %0d", test_number);

                $display("Result:");
                $display("[%0d  %0d]", c00, c01);
                $display("[%0d  %0d]", c10, c11);

            end
        end
    endtask

    initial begin

        clk = 0;
        rst = 1;
        en = 1;

        a_row0 = 0;
        a_row1 = 0;
        b_col0 = 0;
        b_col1 = 0;

        $dumpfile("systolic_array_2x2.vcd");
        $dumpvars(0, systolic_array_2x2_tb);

        run_test(
            1,
            1, 2, 3, 4,
            5, 6, 7, 8,
            19, 22, 43, 50
        );

        run_test(
            2,
            -2, 3, 4, -5,
            6, -7, 8, 9,
            12, 41, -16, -73
        );

        run_test(
            3,
            -128, -128, -128, -128,
            -128, -128, -128, -128,
            32768, 32768, 32768, 32768
        );

        run_test(
            4,
            -128, -128, -128, -128,
            127, 127, 127, 127,
            -32512, -32512, -32512, -32512
        );

        $display("--------------------------------");
        $display("ALL MATRIX MULTIPLICATION TESTS PASSED!");
        $display("--------------------------------");

        $finish;

    end

endmodule