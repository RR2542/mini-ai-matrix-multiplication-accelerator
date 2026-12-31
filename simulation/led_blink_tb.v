
`timescale 1ns / 1ps

module led_blink_tb;

    reg clk = 0;
    wire led;

    led_blink dut (
        .clk(clk),
        .led(led)
    );

    always #41.667 clk = ~clk;

    initial begin
        $dumpfile("simulation/led_blink.vcd");
        $dumpvars(0, led_blink_tb);

        // Start near the counter limit for a short test
        #10;
        dut.counter = 23'd5999995;

        #1000;
        $finish;
    end

endmodule
