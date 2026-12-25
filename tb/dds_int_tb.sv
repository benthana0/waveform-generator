`timescale 1ns/1ps

module dds_integration_tb;

    logic clk = 0;
    logic rst;
    logic [31:0] phase_step;
    logic [1:0] wave_sel;
    logic [7:0] amplitude;
    logic pwm_out;

    dds dut (
        .clk(clk),
        .rst(rst),
        .phase_step(phase_step),
        .wave_sel(wave_sel),
        .amplitude(amplitude),
        .pwm_out(pwm_out)
    );

    always #5 clk = ~clk;

    task automatic check_pwm_frame(
        input logic [31:0] expected_phase,
        input logic [7:0] expected_duty
    );

        int high_count;

        high_count = 0;

        for (int i = 0; i < 256; i++) begin

            assert (dut.u_pwm.counter === i[7:0])
                else $fatal(1, "Incorrect counter at cycle %0d", i);

            assert (dut.phase === expected_phase)
                else $fatal(1, "Incorrect phase at cycle %0d", i);

            assert (dut.u_pwm.duty_reg === expected_duty)
                else $fatal(1, "Incorrect duty at cycle %0d", i);

            assert (dut.sample_en === (i == 255))
                else $fatal(1, "Incorrect sample_en at cycle %0d", i);

            assert (pwm_out === (i < expected_duty))
                else $fatal(1, "Incorrect PWM output at cycle %0d", i);

            if (pwm_out)
                high_count++;

            @(negedge clk);

        end

        assert (high_count == expected_duty)
            else $fatal(1, "Expected %0d high cycles, got %0d",
                        expected_duty, high_count);

        $display("PASS: Phase = %h, Duty = %0d, High cycles = %0d",
                expected_phase, expected_duty, high_count);

    endtask

    initial begin

        rst = 1'b1;
        wave_sel = 2'd3;
        amplitude = 8'd255;
        phase_step = 32'h4000_0000;

        repeat (2) @(posedge clk);
        @(negedge clk);

        assert (dut.phase === 32'd0)
            else $fatal(1, "Phase failed to reset");

        assert (dut.u_pwm.counter === 8'd0)
            else $fatal(1, "PWM counter failed to reset");

        assert (dut.u_pwm.duty_reg === 8'd0)
            else $fatal(1, "Duty register failed to reset");

        assert (dut.sample_en === 1'b0)
            else $fatal(1, "Sample enable high during reset");

        assert (pwm_out === 1'b0)
            else $fatal(1, "PWM output high during reset");

        $display("PASS: Reset verification");

        rst = 1'b0;
        
        for (int i = 1; i <= 255; i++) begin

            @(negedge clk);

            assert (dut.u_pwm.counter === i[7:0])
                else $fatal(1, "Incorrect PWM counter at cycle %0d", i);

            assert (dut.phase === 32'h0000_0000)
                else $fatal(1, "Phase advanced early at cycle %0d", i);

            assert (dut.u_pwm.duty_reg === 8'd0)
                else $fatal(1, "Duty register updated early at cycle %0d", i);

            assert (dut.sample_en === (i == 255))
                else $fatal(1, "Incorrect sample_en at cycle %0d", i);

            assert (pwm_out === 1'b0)
                else $fatal(1, "Unexpected PWM output at cycle %0d", i);

        end

        $display("PASS: First 255 clock cycles");

        @(negedge clk);

        assert (dut.u_pwm.counter === 8'd0)
            else $fatal(1, "PWM counter failed to roll over");

        assert (dut.phase === 32'h4000_0000)
            else $fatal(1, "Incorrect phase after first rollover");

        assert (dut.u_pwm.duty_reg === 8'd128)
            else $fatal(1, "Incorrect duty after first rollover");

        assert (dut.sample_en === 1'b0)
            else $fatal(1, "sample_en failed to deassert");

        assert (pwm_out === 1'b1)
            else $fatal(1, "PWM output failed to go high");

        $display("PASS: First PWM rollover");
    
        check_pwm_frame(32'h4000_0000, 8'd128);
        check_pwm_frame(32'h8000_0000, 8'd255);
        check_pwm_frame(32'hC000_0000, 8'd128);
        check_pwm_frame(32'h0000_0000, 8'd0);

        $display("PASS: Complete sine wave verification");

        $finish;

    end

        

endmodule