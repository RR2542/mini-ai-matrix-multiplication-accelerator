
// Project 01: Mini AI Matrix Multiplication Accelerator
// Phase 3: Multiply-Accumulate Unit
// Author: Ryan Roque

module mac_unit (
    input wire clk,
    input wire reset,
    input wire enable,
    input wire [3:0] a,
    input wire [3:0] b,
    output reg [8:0] acc
);

    // 8-bit multiplication result
    wire [7:0] product;

    assign product = a * b;

    // 9-bit accumulator register
    always @(posedge clk) begin
        if (reset)
            acc <= 9'd0;
        else if (enable)
            acc <= acc + {1'b0, product};
    end

endmodule
