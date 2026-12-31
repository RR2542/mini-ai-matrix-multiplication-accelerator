`timescale 1ns / 1ps

// Project 01: Mini AI Matrix Multiplication Accelerator
// Phase 5: Integrated Hardware Testbench
// Author: Ryan Roque

module accelerator_top_tb;

    reg clk = 0;
    reg [7:0] sw = 0;

    wire led;
    wire [6:0] seg;
    wire digit;

    accelerator_top dut (
        .clk(clk),
        .sw(sw),
        .led(led),
        .seg(seg),
        .digit(digit)
    );

    always #41.667 clk = ~clk;

    // Allow switch debounce logic to settle
    task settle;
        begin
            repeat (270000) @(negedge clk);
        end
    endtask

    // Load one matrix element
    task load_value;
        input [2:0] address;
        input [3:0] value;
        begin
            sw = {1'b0, address, value};
            settle;

            sw[7] = 1;
            settle;

            sw[7] = 0;
            settle;
        end
    endtask

    initial begin

        settle;

        // Load Matrix A
        load_value(3'd0, 4'd1);
        load_value(3'd1, 4'd2);
        load_value(3'd2, 4'd3);
        load_value(3'd3, 4'd4);

        // Load Matrix B
        load_value(3'd4, 4'd5);
        load_value(3'd5, 4'd6);
        load_value(3'd6, 4'd7);
        load_value(3'd7, 4'd8);

        $display("Matrix multiplication results:");
        $display("C00 = %0d", dut.result00);
        $display("C01 = %0d", dut.result01);
        $display("C10 = %0d", dut.result10);
        $display("C11 = %0d", dut.result11);

        if (dut.result00 === 9'd19 &&
            dut.result01 === 9'd22 &&
            dut.result10 === 9'd43 &&
            dut.result11 === 9'd50)
            $display("MATRIX TEST PASSED");
        else
            $fatal(1, "MATRIX TEST FAILED");

        // Check display selection
        sw = 8'h00;
        settle;
        if (dut.display_value !== 8'h13)
            $fatal(1, "C00 display failed");

        sw = 8'h10;
        settle;
        if (dut.display_value !== 8'h16)
            $fatal(1, "C01 display failed");

        sw = 8'h20;
        settle;
        if (dut.display_value !== 8'h2B)
            $fatal(1, "C10 display failed");

        sw = 8'h30;
        settle;
        if (dut.display_value !== 8'h32)
            $fatal(1, "C11 display failed");

        $display("DISPLAY SELECTION TEST PASSED");
        $display("ALL INTEGRATION TESTS PASSED");

        $finish;
    end

endmodule