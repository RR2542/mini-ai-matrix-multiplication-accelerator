
`timescale 1ns / 1ps

// Project 01: Mini AI Matrix Multiplication Accelerator
// MAC Unit Testbench
// Author: Ryan Roque

module mac_unit_tb;

    reg clk = 0;
    reg reset = 1;
    reg enable = 0;
    reg [3:0] a = 0;
    reg [3:0] b = 0;

    wire [8:0] acc;

    mac_unit dut (
        .clk(clk),
        .reset(reset),
        .enable(enable),
        .a(a),
        .b(b),
        .acc(acc)
    );

    // 12 MHz clock
    always #41.667 clk = ~clk;

    task check;
        input [8:0] expected;
        begin
            @(posedge clk);
            #1;
            if (acc !== expected)
                $fatal(1, "FAIL: Expected %0d, Got %0d",
                       expected, acc);
            else
                $display("PASS: Accumulator = %0d", acc);
        end
    endtask

    initial begin
        $dumpfile("simulation/mac_unit.vcd");
        $dumpvars(0, mac_unit_tb);

        // Test 1: Reset
        check(0);

        // Test 2: First multiplication
        @(negedge clk);
        reset = 0;
        enable = 1;
        a = 1;
        b = 5;
        check(5);

        // Test 3: Accumulation
        @(negedge clk);
        a = 2;
        b = 7;
        check(19);

        // Test 4: Enable disabled
        @(negedge clk);
        enable = 0;
        a = 15;
        b = 15;
        check(19);

        // Test 5: Reset accumulator
        @(negedge clk);
        reset = 1;
        check(0);

        // Test 6: Maximum multiplication
        @(negedge clk);
        reset = 0;
        enable = 1;
        a = 15;
        b = 15;
        check(225);

        // Test 7: Maximum two-product accumulation
        check(450);

        // Test 8: Zero multiplication
        @(negedge clk);
        a = 0;
        b = 15;
        check(450);

        $display("ALL 8 MAC TESTS PASSED.");
        $finish;
    end

endmodule
