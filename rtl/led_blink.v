
module led_blink (
    input wire clk,
    output reg led = 1'b0
);

    reg [22:0] counter = 23'd0;

    always @(posedge clk) begin
        if (counter == 23'd5999999) begin
            counter <= 23'd0;
            led <= ~led;
        end else begin
            counter <= counter + 1'b1;
        end
    end

endmodule
