module siso_shift_param #(
    parameter DEPTH = 4
)(
    input  wire clk,
    input  wire rst,
    input  wire en,
    input  wire shift_in,
    output wire shift_out
);
    reg [DEPTH-1:0] shift_reg;

    // Implement Parameterized SISO Shift Register
    always @(posedge clk) begin
        if (rst) 
            shift_reg <= {DEPTH{1'b0}};
        else
            shift_reg <= en? {shift_reg[DEPTH-2:0], shift_in} : shift_reg;
    end
    assign shift_out = shift_reg[DEPTH-1];
endmodule