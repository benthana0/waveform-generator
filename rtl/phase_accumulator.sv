module phase_accumulator #(
    parameter int PHASE_WIDTH = 32
)(
    input  logic clk,
    input  logic rst,
    input  logic sample_en,
    input  logic [PHASE_WIDTH-1:0] phase_step,
    output logic [PHASE_WIDTH-1:0] phase_out
);

    always_ff @(posedge clk) begin
        
        if (rst) 
            phase_out <= '0;

        else if (sample_en) begin
            phase_out <= phase_out + phase_step;
        end

    end

endmodule