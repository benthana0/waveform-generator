module waveform_mux #(
    parameter int AMP_WIDTH = 8
)(
    input  logic [AMP_WIDTH-1:0] saw_in,
    input  logic [AMP_WIDTH-1:0] square_in,
    input  logic [AMP_WIDTH-1:0] triangle_in,
    input  logic [AMP_WIDTH-1:0] sine_in,
    input  logic [1:0] wave_sel,
    output logic [AMP_WIDTH-1:0] wave_out
);

    always_comb begin
        case (wave_sel)
            2'b00: wave_out = saw_in;
            2'b01: wave_out = square_in;
            2'b10: wave_out = triangle_in;
            2'b11: wave_out = sine_in;
            default: wave_out = '0;
        endcase
    end

endmodule