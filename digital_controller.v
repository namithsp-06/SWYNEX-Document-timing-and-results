// Simulated Digital Controller - Task 2 (Synthesizable RTL)
// Logic rule: output_y = (~reset) & enable & input_a & input_b
module digital_controller (
    input  wire clk,
    input  wire reset,
    input  wire enable,
    input  wire input_a,
    input  wire input_b,
    output reg  output_y
);

    always @(posedge clk) begin
        if (reset) begin
            output_y <= 1'b0;
        end else if (enable) begin
            output_y <= input_a & input_b;
        end else begin
            output_y <= 1'b0;
        end
    end

endmodule
