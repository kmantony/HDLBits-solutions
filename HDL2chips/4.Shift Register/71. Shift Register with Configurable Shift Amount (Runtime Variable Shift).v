module shift_var_tap #(
    parameter DEPTH = 4
)(
    input                            clk,
    input                            rst,
    input                            shift_in,
    input        [$clog2(DEPTH)-1:0] shift_amt,
    output wire                      shift_out
);
    // Implement Shift Register with Configurable Shift Amount
    reg [DEPTH-1:0] shift_reg;
    always @ (posedge clk) begin
        if (rst)
            shift_reg <= {DEPTH{1'b0}};
        else begin
            shift_reg <= {shift_reg[DEPTH-2:0], shift_in};
        end
    end
    assign shift_out = shift_reg[shift_amt];
endmodule