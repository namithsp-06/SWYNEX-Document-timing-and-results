`timescale 1ns/1ps

// Self-Checking Testbench for Simulated Digital Controller (Task 3)
// Tests all 16 combinations (T01-T16) from practice-data.csv
module tb_digital_controller;

    reg  clk;
    reg  reset;
    reg  enable;
    reg  input_a;
    reg  input_b;
    wire output_y;

    integer i;
    reg expected_y;
    integer pass_count;
    integer fail_count;

    // Instantiate the Device Under Test (DUT) from Task 2
    digital_controller dut (
        .clk(clk),
        .reset(reset),
        .enable(enable),
        .input_a(input_a),
        .input_b(input_b),
        .output_y(output_y)
    );

    // 10 ns period clock (rising edge every 10 ns)
    initial clk = 1'b0;
    always #5 clk = ~clk;

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0, tb_digital_controller);

        pass_count = 0;
        fail_count = 0;

        $display("Case | reset enable input_a input_b | expected observed | status");
        $display("----------------------------------------------------------------");

        for (i = 0; i < 16; i = i + 1) begin
            // Drive inputs matching rows T01 (i=0) through T16 (i=15)
            {reset, enable, input_a, input_b} = i[3:0];
            expected_y = (~reset) & enable & input_a & input_b;

            // Wait for rising clock edge plus 1 ns settle time
            @(posedge clk);
            #1;

            if (output_y === expected_y) begin
                pass_count = pass_count + 1;
                $display("T%02d  |   %b      %b       %b       %b    |    %b        %b     | PASS",
                         i + 1, reset, enable, input_a, input_b, expected_y, output_y);
            end else begin
                fail_count = fail_count + 1;
                $display("T%02d  |   %b      %b       %b       %b    |    %b        %b     | FAIL",
                         i + 1, reset, enable, input_a, input_b, expected_y, output_y);
            end
        end

        $display("----------------------------------------------------------------");
        $display("Summary: %0d/16 PASSED, %0d FAILED", pass_count, fail_count);
        $finish;
    end

endmodule
