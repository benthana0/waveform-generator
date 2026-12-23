module phase_to_amplitude #(
    parameter int PHASE_WIDTH = 32,
    parameter int AMP_WIDTH = 8
)(
    input  logic [PHASE_WIDTH-1:0] phase_in,
    output logic [AMP_WIDTH-1:0] saw_out,
    output logic [AMP_WIDTH-1:0] square_out,
    output logic [AMP_WIDTH-1:0] triangle_out,
    output logic [7:0] sine_out
);

    logic [7:0] sine_rom [0:255];
    logic [7:0] address;

    assign saw_out = phase_in[PHASE_WIDTH-1:PHASE_WIDTH-AMP_WIDTH];

    assign square_out = phase_in[PHASE_WIDTH-1] ? '1 : '0;

    assign triangle_out = phase_in[PHASE_WIDTH-1] ? 
        ~phase_in[PHASE_WIDTH-2 -: AMP_WIDTH] : phase_in[PHASE_WIDTH-2 -: AMP_WIDTH];

    assign address = phase_in[PHASE_WIDTH-1 -: 8];
    
    initial begin
        $readmemh("sine.mem", sine_rom);
    end

    assign sine_out = sine_rom[address];

endmodule