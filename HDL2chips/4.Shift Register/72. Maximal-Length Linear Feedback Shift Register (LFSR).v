module shift_lfsr #(
    parameter DEPTH = 4
)(
    input                      clk,
    input                      rst,
    input                      en,
    output reg   [DEPTH-1:0]   lfsr_out
);
    // Implement Maximal-Length Linear Feedback Shift Register
    wire feedback_bit;
    always @ (posedge clk) begin
        if (rst) begin
            lfsr_out <= {{DEPTH-1{1'b0}},1'b1};
        end
        else begin
            lfsr_out <= en? {lfsr_out[DEPTH-2:0], feedback_bit} : lfsr_out;
        end
    end
    assign feedback_bit = lfsr_out[DEPTH-1]^lfsr_out[DEPTH-2];
endmodule