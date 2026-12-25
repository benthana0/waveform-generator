module top (
    input  logic clk,
    input  logic btn,
    output logic led,
    output logic pwm_out
);

    localparam logic [31:0] PHASE_STEP = 32'd9162597;
    localparam logic [1:0]  WAVE_SEL   = 2'b11;
    localparam logic [7:0]  AMPLITUDE  = 8'd255;

    (* ASYNC_REG = "TRUE" *) logic btn_meta;
    (* ASYNC_REG = "TRUE" *) logic rst;

    square_gen #(
        .HALF_PERIOD_CYCLES(6_000_000)
    ) u_square_gen (
        .clk(clk),
        .rst(rst),
        .square_out(led)
    );

    dds u_dds (
        .clk(clk),
        .rst(rst),
        .phase_step(PHASE_STEP),
        .wave_sel(WAVE_SEL),
        .amplitude(AMPLITUDE),
        .pwm_out(pwm_out)
    );

    always_ff @(posedge clk) begin
        
        btn_meta <= btn;
        rst <= btn_meta;

    end

endmodule