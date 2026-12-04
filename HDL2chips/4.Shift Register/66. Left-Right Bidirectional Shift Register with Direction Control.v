module shift_bidir #(
    parameter DEPTH = 4
)(
    input                      clk,
    input                      rst,
    input                      en,
    input                      dir,
    input                      shift_in,
    output wire                shift_out
);
    // Implement Left/Right Bidirectional Shift Register
    reg [DEPTH-1:0] shift_reg;
    always @ (posedge clk) begin
        if (rst)
            shift_reg <= {DEPTH{1'b0}};
        else begin
            if (en)
                shift_reg <= dir? {shift_reg[DEPTH-2:0], shift_in}:{shift_in, shift_reg[DEPTH-1:1]};
            else
                shift_reg <= shift_reg;
        end
    end
    assign shift_out = dir? shift_reg[DEPTH-1] : shift_reg[0];
endmodule