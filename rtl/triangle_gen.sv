module triangle_gen #(
    parameter int WIDTH = 8
)(
    input  logic clk,
    input  logic rst,
    input  logic sample_en,
    output logic [WIDTH-1:0] triangle_out
);

    logic direction;

    always_ff @(posedge clk) begin
        
        if (rst) begin
            triangle_out <= '0;
            direction <= 1'b1;
        end

        else if (sample_en) begin
            
            if (triangle_out == '1) begin
                direction <= 1'b0;
                triangle_out <= triangle_out - 1'b1;
            end

            else if (triangle_out == '0) begin
                direction <= 1'b1;
                triangle_out <= triangle_out + 1'b1;
            end

            else if (direction)
                triangle_out <= triangle_out + 1'b1;

            else
                triangle_out <= triangle_out - 1'b1;

        end

    end 

endmodule