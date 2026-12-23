`timescale 1ns/1ps

module dds_tb;

    localparam int PHASE_WIDTH = 32;
    localparam int AMP_WIDTH = 8;

    logic clk = 0;
    logic rst;
    logic sample_en;
    logic [7:0] sine_out;

    logic [PHASE_WIDTH-1:0] phase_step;
    logic [PHASE_WIDTH-1:0] phase;

    logic [AMP_WIDTH-1:0] saw_out;
    logic [AMP_WIDTH-1:0] square_out;
    logic [AMP_WIDTH-1:0] triangle_out;

    logic [1:0] wave_sel;
    logic [7:0] amplitude;
    logic [7:0] selected_wave;
    logic [7:0] scaled_wave;

    phase_accumulator #(
        .PHASE_WIDTH(PHASE_WIDTH)
    ) u_phase_accumulator (
        .clk(clk),
        .rst(rst),
        .sample_en(sample_en),
        .phase_step(phase_step),    
        .phase_out(phase)
    );

    phase_to_amplitude #(
        .PHASE_WIDTH(PHASE_WIDTH),
        .AMP_WIDTH(AMP_WIDTH)
    ) u_phase_to_amplitude (
        .phase_in(phase),    
        .saw_out(saw_out),
        .square_out(square_out),
        .triangle_out(triangle_out),
        .sine_out(sine_out)
    );

    waveform_mux #(
        .AMP_WIDTH(AMP_WIDTH)
    ) u_waveform_mux (
        .saw_in(saw_out),
        .square_in(square_out),
        .triangle_in(triangle_out),
        .sine_in(sine_out),
        .wave_sel(wave_sel),
        .wave_out(selected_wave)
    );

    amplitude_scaler u_amplitude_scaler (
        .wave_in(selected_wave),
        .amplitude(amplitude),
        .wave_out(scaled_wave)
    );
    
    always #5 clk = ~clk;

    initial begin

        rst = 1'b1;
        sample_en = 1'b1;
        phase_step = 32'h0100_0000;
        wave_sel = 2'b00;
        amplitude = 8'd255;

        repeat (2) @(posedge clk);

        @(negedge clk);
        rst = 1'b0;

        repeat (512) @(posedge clk);

        @(negedge clk);
        phase_step = 32'h0200_0000;

        repeat (512) @(posedge clk);

        @(negedge clk);
        phase_step = 32'h0400_0000;

        repeat (288) @(posedge clk);

        @(negedge clk);
        sample_en = 1'b0;

        repeat (64) @(posedge clk);

        @(negedge clk);
        sample_en = 1'b1;
        phase_step = 32'h0100_0000;

        repeat (384) @(posedge clk);

        @(negedge clk);

        //waveform sel tests
        phase_step = 32'h0100_0000;
        amplitude = 8'd255;

        wave_sel = 2'b00;
        repeat (256) @(negedge clk);

        wave_sel = 2'b01;
        repeat (256) @(negedge clk);

        wave_sel = 2'b10;
        repeat (256) @(negedge clk);

        wave_sel = 2'b11;
        repeat (256) @(negedge clk);

        //amplitude scaling tests
        amplitude = 8'd192;
        repeat (256) @(negedge clk);

        amplitude = 8'd128;
        repeat (256) @(negedge clk);

        amplitude = 8'd64;
        repeat (256) @(negedge clk);

        amplitude = 8'd0;
        repeat (256) @(negedge clk);

        amplitude = 8'd255;
        repeat (256) @(negedge clk);

        $finish;

    end

endmodule

    