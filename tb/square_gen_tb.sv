`timescale 1ns/1ps

module square_gen_tb;

    logic clk = 0;
    logic rst;
    logic square_out;

    square_gen #(
        .HALF_PERIOD_CYCLES(3)
    ) dut (
        .clk(clk),
        .rst(rst),
        .square_out(square_out)
    );

    always #5 clk = ~clk;

    initial begin

        rst = 1'b1;

        repeat (2) @(posedge clk);

        @(negedge clk);
        rst = 1'b0;

        repeat (12) @(posedge clk);

        @(negedge clk);

        $finish;

    end

endmodule