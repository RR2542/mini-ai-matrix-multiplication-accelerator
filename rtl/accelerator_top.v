// Project 01: Mini AI Matrix Multiplication Accelerator
// Phase 5: FPGA Hardware Integration
// Author: Ryan Roque

module accelerator_top (
    input wire clk,
    input wire [7:0] sw,
    output wire led,
    output wire [6:0] seg,
    output wire digit
);

    // Power-on reset
    reg [3:0] reset_count = 0;
    wire reset = (reset_count != 4'hF);

    always @(posedge clk) begin
        if (reset)
            reset_count <= reset_count + 1'b1;
    end

    // Synchronize physical switches
    reg [7:0] sw_meta = 0;
    reg [7:0] sw_sync = 0;
    reg [7:0] sw_stable = 0;
reg [7:0] sw_candidate = 0;
reg [17:0] debounce_count = 0;

always @(posedge clk) begin
    if (sw_sync != sw_candidate) begin
        sw_candidate <= sw_sync;
        debounce_count <= 0;
    end
    else if (!(&debounce_count)) begin
        debounce_count <= debounce_count + 1'b1;
    end
    else begin
        sw_stable <= sw_candidate;
    end
end

    always @(posedge clk) begin
        sw_meta <= sw;
        sw_sync <= sw_meta;
    end

    // Matrix input registers
    reg [3:0] a00, a01, a10, a11;
    reg [3:0] b00, b01, b10, b11;

    wire [8:0] c00, c01, c10, c11;
    wire done;

    reg start;
    reg load_previous;
    reg result_ready;

    // Matrix multiplication engine
    matrix_multiplier accelerator (
        .clk(clk),
        .reset(reset),
        .start(start),

        .a00(a00),
        .a01(a01),
        .a10(a10),
        .a11(a11),

        .b00(b00),
        .b01(b01),
        .b10(b10),
        .b11(b11),

        .c00(c00),
        .c01(c01),
        .c10(c10),
        .c11(c11),

        .done(done)
    );

    // Input loading and calculation control
    always @(posedge clk) begin
        if (reset) begin
            a00 <= 0;
            a01 <= 0;
            a10 <= 0;
            a11 <= 0;

            b00 <= 0;
            b01 <= 0;
            b10 <= 0;
            b11 <= 0;

            start <= 0;
            load_previous <= 0;
            result_ready <= 0;
        end
        else begin
            start <= 0;
            load_previous <= sw_sync[7];

            if (done)
                result_ready <= 1;

            if (sw_sync[7] && !load_previous) begin
                case (sw_sync[6:4])
                    3'b000: a00 <= sw_sync[3:0];
                    3'b001: a01 <= sw_sync[3:0];
                    3'b010: a10 <= sw_sync[3:0];
                    3'b011: a11 <= sw_sync[3:0];
                    3'b100: b00 <= sw_sync[3:0];
                    3'b101: b01 <= sw_sync[3:0];
                    3'b110: b10 <= sw_sync[3:0];
                    3'b111: b11 <= sw_sync[3:0];
                endcase

                start <= 1;
                result_ready <= 0;
            end
        end
    end

    // Active-low onboard red LED
    assign led = ~result_ready;
        // Capture completed matrix results
    reg [8:0] result00, result01;
    reg [8:0] result10, result11;

    always @(posedge clk) begin
        if (reset) begin
            result00 <= 0;
            result01 <= 0;
            result10 <= 0;
            result11 <= 0;
        end
        else if (done) begin
            result00 <= c00;
            result01 <= c01;
            result10 <= c10;
            result11 <= c11;
        end
    end

    // Select matrix output
    reg [8:0] selected_result;

    always @(*) begin
        case (sw_stable[5:4])
            2'b00: selected_result = result00;
            2'b01: selected_result = result01;
            2'b10: selected_result = result10;
            2'b11: selected_result = result11;
        endcase
    end

    // Select upper or lower result bits
    wire [7:0] display_value;

    assign display_value = sw_stable[6] ?
        {7'b0, selected_result[8]} :
        selected_result[7:0];

    // Seven-segment display driver
    seven_segment display_driver (
        .clk(clk),
        .value(display_value),
        .seg(seg),
        .digit(digit)
    );

endmodule