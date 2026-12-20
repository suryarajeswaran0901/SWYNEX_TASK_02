// logic.v - Task 02: synthesizable controller
// y = ~reset & enable & input_a & input_b, registered on the rising clock edge
// Synchronous active-high reset. No delays, no initial blocks: synthesizable.
module controller (
    input  wire clk,
    input  wire reset,
    input  wire enable,
    input  wire input_a,
    input  wire input_b,
    output reg  y
);
    always @(posedge clk) begin
        if (reset)
            y <= 1'b0;                          // reset wins
        else
            y <= enable & input_a & input_b;    // store the result
    end
endmodule