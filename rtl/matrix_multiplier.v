
// Project 01: Mini AI Matrix Multiplication Accelerator
// 2x2 Parallel Matrix Multiplication Engine
// Author: Ryan Roque

module matrix_multiplier (
    input wire clk,
    input wire reset,
    input wire start,

    input wire [3:0] a00, a01, a10, a11,
    input wire [3:0] b00, b01, b10, b11,

    output wire [8:0] c00, c01, c10, c11,
    output reg done
);

    // Controller states
    localparam IDLE   = 3'd0;
    localparam CLEAR  = 3'd1;
    localparam STEP1  = 3'd2;
    localparam STEP2  = 3'd3;
    localparam FINISH = 3'd4;

    reg [2:0] state;

    // MAC control signals
    wire mac_reset;
    wire mac_enable;

    assign mac_reset = reset || (state == CLEAR);
    assign mac_enable = !reset &&
                        ((state == STEP1) ||
                         (state == STEP2));

    // Select matrix elements
    wire [3:0] row0;
    wire [3:0] row1;
    wire [3:0] col0;
    wire [3:0] col1;

    assign row0 = (state == STEP2) ? a01 : a00;
    assign row1 = (state == STEP2) ? a11 : a10;
    assign col0 = (state == STEP2) ? b10 : b00;
    assign col1 = (state == STEP2) ? b11 : b01;

    // Four parallel MAC units

    mac_unit mac00 (
        .clk(clk),
        .reset(mac_reset),
        .enable(mac_enable),
        .a(row0),
        .b(col0),
        .acc(c00)
    );

    mac_unit mac01 (
        .clk(clk),
        .reset(mac_reset),
        .enable(mac_enable),
        .a(row0),
        .b(col1),
        .acc(c01)
    );

    mac_unit mac10 (
        .clk(clk),
        .reset(mac_reset),
        .enable(mac_enable),
        .a(row1),
        .b(col0),
        .acc(c10)
    );

    mac_unit mac11 (
        .clk(clk),
        .reset(mac_reset),
        .enable(mac_enable),
        .a(row1),
        .b(col1),
        .acc(c11)
    );

    // Finite state machine
    always @(posedge clk) begin
        if (reset) begin
            state <= IDLE;
            done <= 0;
        end
        else begin
            case (state)

                IDLE: begin
                    done <= 0;
                    if (start)
                        state <= CLEAR;
                end

                CLEAR: begin
                    state <= STEP1;
                end

                STEP1: begin
                    state <= STEP2;
                end

                STEP2: begin
                    state <= FINISH;
                end

                FINISH: begin
                    done <= 1;
                    state <= IDLE;
                end

                default: begin
                    state <= IDLE;
                    done <= 0;
                end

            endcase
        end
    end

endmodule
