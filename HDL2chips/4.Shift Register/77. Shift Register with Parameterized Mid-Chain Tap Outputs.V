module shift_taps #(
    parameter DEPTH = 4
)(
    input                      clk,
    input                      rst,
    input                      shift_in,
    output wire                shift_out,
    output wire  [DEPTH-1:0]   taps
);
    // Implement Shift Register with Parameterized Mid-Chain Tap Outputs
    reg [DEPTH-1:0] shift_reg;
    always @ (posedge clk) begin
        if (rst)
            shift_reg <= {DEPTH{1'b0}};
        else 
            shift_reg <= {shift_reg[DEPTH-2:0], shift_in};
    end
    assign shift_out = taps[DEPTH-1];
    assign taps = shift_reg;
endmodule