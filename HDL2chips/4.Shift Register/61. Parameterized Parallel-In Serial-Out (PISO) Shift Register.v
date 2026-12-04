module piso_shift_param #(
    parameter DEPTH = 4
)(
    input                      clk,
    input                      rst,
    input                      load,
    input                      en,
    input       [DEPTH-1:0]    parallel_in,
    output wire                shift_out
);
    // Implement Parameterized PISO Shift Register
    reg [DEPTH-1:0] shift_reg;
    always @ (posedge clk) begin
        if (rst)
            shift_reg <= {DEPTH-1{1'b0}};
        else begin
            if (load)
                shift_reg <= parallel_in;
            else
                shift_reg <= en? {shift_reg[DEPTH-2:0], 1'b0}: shift_reg;
        end
    end
    assign shift_out = shift_reg[DEPTH-1];
endmodule