module ramp_gen #(
    parameter int WIDTH = 8
)(
    input  logic clk,
    input  logic rst,
    input  logic sample_en,
    output logic [WIDTH-1:0] ramp_out
);

    always_ff @(posedge clk) begin
        
        if (rst)
            ramp_out <= '0;

        else if (sample_en)
            ramp_out <= ramp_out + 1'b1;

    end

endmodule