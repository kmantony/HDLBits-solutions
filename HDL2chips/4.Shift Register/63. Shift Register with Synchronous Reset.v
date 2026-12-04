module shift_sync_reset #(
    parameter DEPTH = 4
)(
    input                      clk,
    input                      rst,
    input                      shift_in,
    output wire                shift_out
);
    // Implement Shift Register with Synchronous Reset
    reg [DEPTH-1:0] shift_reg;
    always @(posedge clk) begin
        if (rst)
            shift_reg <= {DEPTH{1'b0}};
        else
            shift_reg <= {shift_reg[DEPTH-2:0], shift_in};
    end
    assign shift_out = shift_reg[DEPTH-1];
endmodule