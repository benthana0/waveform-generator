module dds (
    input  logic clk,
    input  logic rst,
    input  logic [31:0] phase_step,
    input  logic [1:0] wave_sel,
    input  logic [7:0] amplitude,
    output logic pwm_out
);

    localparam int PHASE_WIDTH = 32;
    localparam int AMP_WIDTH = 8;

    logic sample_en;
    logic [PHASE_WIDTH-1:0] phase;

    logic [AMP_WIDTH-1:0] saw_out;
    logic [AMP_WIDTH-1:0] square_out;
    logic [AMP_WIDTH-1:0] triangle_out;
    logic [AMP_WIDTH-1:0] sine_out;

    logic [AMP_WIDTH-1:0] selected_wave;
    logic [AMP_WIDTH-1:0] scaled_wave;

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

    pwm #(
        .PWM_WIDTH(AMP_WIDTH)
    ) u_pwm (
        .clk(clk),
        .rst(rst),
        .duty_in(scaled_wave),
        .pwm_out(pwm_out),
        .sample_en(sample_en)
    );

endmodule