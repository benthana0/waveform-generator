module amplitude_scaler (
    input  logic [7:0] wave_in,
    input  logic [7:0] amplitude,
    output logic [7:0] wave_out
);

    logic signed [8:0] centered;
    logic signed [17:0] product;
    logic signed [8:0] scaled;

    assign centered = $signed({1'b0, wave_in}) - 9'sd128;

    assign product = centered * $signed({1'b0, amplitude});

    assign scaled = product >>> 8;

    assign wave_out = (amplitude == 8'd255) ? wave_in : scaled + 9'sd128;

endmodule