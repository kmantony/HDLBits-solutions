module sipo_shift_param #(
    parameter DEPTH = 4
)(
    input                      clk,
    input                      rst,
    input                      en,
    input                      shift_in,
    output wire                shift_out,
    output reg  [DEPTH-1:0]    parallel_out
);
    // Implement Parameterized SIPO Shift Register
    always @(posedge clk) begin
        if (rst) 
            parallel_out <= {DEPTH{1'b0}};
        else 
            parallel_out <= en? {parallel_out[DEPTH-2:0], shift_in} : parallel_out;
    end
    assign shift_out = parallel_out[DEPTH-1];
endmodule