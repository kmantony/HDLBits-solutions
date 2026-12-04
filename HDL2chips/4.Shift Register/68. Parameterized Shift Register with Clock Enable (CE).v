module shift_ce #(
    parameter DEPTH = 4
)(
    input                      clk,
    input                      rst,
    input                      ce,
    input                      shift_in,
    output wire                shift_out
);
    // Implement Parameterized Shift Register with Clock Enable
    reg [DEPTH-1:0] shift_reg;
    always @ (posedge clk) begin
        if (rst)
            shift_reg <= {DEPTH{1'b0}};
        else
            shift_reg <= ce? {shift_reg[DEPTH-2:0], shift_in} : shift_reg;
    end
    assign shift_out = shift_reg[DEPTH-1];
endmodule