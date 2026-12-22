`timescale 1ns/1ps

module phase_accumulator_tb;

    localparam int WIDTH = 4;

    logic clk = 0;
    logic rst;
    logic sample_en;
    logic [WIDTH-1:0] phase_step;
    logic [WIDTH-1:0] phase_out;    

    longint unsigned expected_phase;
    int checks = 0;

    phase_accumulator #(
        .PHASE_WIDTH(WIDTH)
    ) dut (
        .clk(clk),
        .rst(rst),
        .sample_en(sample_en),
        .phase_step(phase_step),    
        .phase_out(phase_out)
    );

    always #5 clk = ~clk;

    always @(posedge clk) begin

        if (rst)
            expected_phase = 0;

        else if (sample_en)
            expected_phase = (expected_phase + phase_step)
                            % (64'd1 << WIDTH);

        #1;

        assert (phase_out === expected_phase[WIDTH-1:0])
        else begin
            $fatal(1, "FAIL: time=%0t expected=%0d actual=%0d",
                $time, expected_phase, phase_out);
        end

        checks++;

    end

    initial begin

        sample_en = 1'b1;
        phase_step = 4'd1;
        rst = 1'b1;

        repeat (2) @(posedge clk);

        @(negedge clk);
        rst = 1'b0;

        repeat (8) @(posedge clk);

        @(negedge clk);
        phase_step = 4'd2;

        repeat (8) @(posedge clk);

        @(negedge clk);
        phase_step = 4'd3;

        repeat (16) @(posedge clk);
        
        @(negedge clk);
        sample_en = 1'b0;

        repeat (3) @(posedge clk);

        @(negedge clk);
        sample_en = 1'b1;
        phase_step = 4'd0;

        repeat (4) @(posedge clk);

        @(negedge clk);
        sample_en = 1'b0;
        rst = 1'b1;

        repeat (2) @(posedge clk);
        @(negedge clk);

        $display("PASS: %0d phase accumulator checks completed", checks);
        $finish;

    end

endmodule