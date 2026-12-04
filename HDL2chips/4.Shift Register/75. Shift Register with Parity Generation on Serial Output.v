module shift_parity_gen #(
    parameter DEPTH = 4
)(
    input                      clk,
    input                      rst,
    input                      en,
    input                      shift_in,
    output wire                shift_out,
    output reg                 parity_out
);
    // Implement Shift Register with Parity Generation on Serial Output
    reg [DEPTH-1:0] shift_reg;
    always @ (posedge clk) begin
        if (rst) begin
            shift_reg <= {DEPTH{1'b0}};
            parity_out <= 1'b0;
        end
        else begin
            shift_reg <= en? {shift_reg[DEPTH-2:0], shift_in} : shift_reg;
            parity_out <= en? parity_out ^ shift_in : parity_out ;
        end
    end
    assign shift_out = shift_reg [DEPTH-1];
endmodule