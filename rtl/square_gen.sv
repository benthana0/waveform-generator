module square_gen #(
    parameter int HALF_PERIOD_CYCLES = 3
)(
    input  logic clk,
    input  logic rst,
    output logic square_out
);

    localparam int WIDTH = (HALF_PERIOD_CYCLES > 1) ? $clog2(HALF_PERIOD_CYCLES) : 1;

    logic [WIDTH-1:0] count;

    //toggle output every 'half-period-cycles'
    always_ff @(posedge clk) begin
        
        if (rst) begin
            count <= '0;
            square_out <= '0;
        end
            
        else if (count == (HALF_PERIOD_CYCLES - 1)) begin
            square_out <= ~square_out;
            count <= '0;
        end
        
        else
            count <= count + 1'b1;

    end 

endmodule