module top (
    input  logic clk,
    input  logic btn,
    output logic led
);

    (* ASYNC_REG = "TRUE" *) logic btn_meta;
    (* ASYNC_REG = "TRUE" *) logic rst;

    square_gen #(
        .HALF_PERIOD_CYCLES(6_000_000)
    ) u_square_gen (
        .clk(clk),
        .rst(rst),
        .square_out(led)
    );

    always_ff @(posedge clk) begin
        
        btn_meta <= btn;
        rst <= btn_meta;

    end

endmodule