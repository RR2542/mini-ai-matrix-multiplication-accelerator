
`timescale 1ns / 1ps

// Project 01: Mini AI Matrix Multiplication Accelerator
// Matrix Multiplication Testbench
// Author: Ryan Roque

module matrix_multiplier_tb;

    reg clk = 0;
    reg reset = 1;
    reg start = 0;

    reg [3:0] a00, a01, a10, a11;
    reg [3:0] b00, b01, b10, b11;

    wire [8:0] c00, c01, c10, c11;
    wire done;

    integer tests_passed = 0;

    matrix_multiplier dut (
        .clk(clk),
        .reset(reset),
        .start(start),

        .a00(a00), .a01(a01),
        .a10(a10), .a11(a11),

        .b00(b00), .b01(b01),
        .b10(b10), .b11(b11),

        .c00(c00), .c01(c01),
        .c10(c10), .c11(c11),

        .done(done)
    );

    // 12 MHz clock
    always #41.667 clk = ~clk;

    task run_test;
        input [31:0] test_number;
        input [8:0] e00, e01, e10, e11;

        begin
            @(negedge clk);
            start = 1;

            @(negedge clk);
            start = 0;

            wait(done == 1);
            #1;

            $display("Test %0d:", test_number);
            $display("[%0d, %0d]", c00, c01);
            $display("[%0d, %0d]", c10, c11);

            if ((c00 !== e00) ||
                (c01 !== e01) ||
                (c10 !== e10) ||
                (c11 !== e11)) begin

                $fatal(1, "FAIL: Matrix mismatch");

            end
            else begin
                tests_passed = tests_passed + 1;
                $display("PASS");
            end

            @(negedge clk);
        end
    endtask

    initial begin

        $dumpfile("simulation/matrix_multiplier.vcd");
        $dumpvars(0, matrix_multiplier_tb);

        repeat (2) @(negedge clk);
        reset = 0;

        // Test 1: Standard multiplication
        a00 = 1; a01 = 2;
        a10 = 3; a11 = 4;

        b00 = 5; b01 = 6;
        b10 = 7; b11 = 8;

        run_test(1, 19, 22, 43, 50);

        // Test 2: Zero matrix
        a00 = 0; a01 = 0;
        a10 = 0; a11 = 0;

        run_test(2, 0, 0, 0, 0);

        // Test 3: Identity matrix
        a00 = 1; a01 = 0;
        a10 = 0; a11 = 1;

        run_test(3, 5, 6, 7, 8);

        // Test 4: Maximum input values
        a00 = 15; a01 = 15;
        a10 = 15; a11 = 15;

        b00 = 15; b01 = 15;
        b10 = 15; b11 = 15;

        run_test(4, 450, 450, 450, 450);

        // Test 5: Mixed input values
        a00 = 2; a01 = 0;
        a10 = 15; a11 = 3;

        b00 = 4; b01 = 7;
        b10 = 1; b11 = 2;

        run_test(5, 8, 14, 63, 111);

        $display("-------------------------");
        $display("ALL %0d MATRIX TESTS PASSED.",
                 tests_passed);

        $finish;
    end

    // Simulation timeout protection
    initial begin
        #100000;
        $fatal(1, "FAIL: Simulation timeout");
    end

endmodule
