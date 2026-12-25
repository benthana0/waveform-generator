module pwm #(
    parameter int PWM_WIDTH = 8
)(
    input  logic clk,
    input  logic rst,
    input  logic [PWM_WIDTH-1:0] duty_in,
    output logic pwm_out,
    output logic sample_en
);

    logic [PWM_WIDTH-1:0] counter;
    logic [PWM_WIDTH-1:0] duty_reg;

    always_ff @(posedge clk) begin

        if (rst) begin

            counter  <= '0;
            duty_reg <= '0;

        end

        else begin

            counter <= counter + 1'b1;

            if (sample_en)
                duty_reg <= duty_in;

        end

    end

assign sample_en = (counter == '1);

assign pwm_out = (counter < duty_reg);

endmodule