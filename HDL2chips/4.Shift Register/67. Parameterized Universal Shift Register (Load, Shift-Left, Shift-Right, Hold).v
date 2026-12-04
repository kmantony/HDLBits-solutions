module shift_universal #(
    parameter DEPTH = 4
)(
    input                      clk,
    input                      rst,
    input        [1:0]         mode,
    input                      shift_in,
    input        [DEPTH-1:0]   parallel_in,
    output reg   [DEPTH-1:0]   parallel_out
);
    // Implement Parameterized Universal Shift Register
    always @ (posedge clk) begin
        if (rst)
            parallel_out <= {DEPTH{1'b0}};
        else begin
            case (mode)
                2'b00: parallel_out <= parallel_out;
                2'b01: parallel_out <= {shift_in, parallel_out[DEPTH-1:1]};
                2'b10: parallel_out <= {parallel_out[DEPTH-2:0], shift_in};
                2'b11: parallel_out <= parallel_in;
                default: parallel_out <= parallel_out;
            endcase
        end
    end
endmodule