`timescale 1ns/1ps

module pwm_tb;

    localparam int PWM_WIDTH = 3;

    logic clk = 0;
    logic rst;
    logic [PWM_WIDTH-1:0] duty_in;
    logic pwm_out;
    logic sample_en;

    pwm #(
        .PWM_WIDTH(PWM_WIDTH)
    ) dut (
        .clk(clk),
        .rst(rst),
        .duty_in(duty_in),
        .pwm_out(pwm_out),
        .sample_en(sample_en)
    );

    always #5 clk = ~clk;

    initial begin

        rst = 1'b1;
        duty_in = 3'd2;

        repeat (2) @(posedge clk);

        @(negedge clk);
        rst = 1'b0;

        repeat (8) @(negedge clk);

        repeat (4) @(negedge clk);
        duty_in = 3'd6;

        repeat (8) @(negedge clk);
        duty_in = 3'd4;

        repeat (8) @(negedge clk);
        duty_in = 3'd0;

        repeat (8) @(negedge clk);
        duty_in = 3'd7;

        repeat (12) @(negedge clk);

        $finish;

    end

endmodule