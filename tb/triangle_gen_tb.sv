`timescale 1ns/1ps

module triangle_gen_tb;

    logic clk = 0;
    logic rst;
    logic sample_en;
    logic [2:0] triangle_out;

    triangle_gen #(
        .WIDTH(3)
    ) dut (
        .clk(clk),
        .rst(rst),
        .sample_en(sample_en),
        .triangle_out(triangle_out)
    );

    always #5 clk = ~clk;

    initial begin

        sample_en = 1'b1;
        rst = 1'b1;

        repeat (2) @(posedge clk);

        @(negedge clk);
        rst = 1'b0;

        repeat (10) @(posedge clk);

        @(negedge clk);
        sample_en = 1'b0;

        repeat (3) @(posedge clk);

        @(negedge clk);
        sample_en = 1'b1;

        repeat (5) @(posedge clk);
        
        @(negedge clk);
        sample_en = 1'b0;
        rst = 1'b1;

        @(posedge clk);
        @(negedge clk);

        $finish;

    end

endmodule