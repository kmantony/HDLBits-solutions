module shift_johnson #(
    parameter DEPTH = 4
)(
    input                      clk,
    input                      rst,
    input                      en,
    output reg   [DEPTH-1:0]   count_out
);
    // Implement Johnson Counter (Twisted Ring Counter)
    always @ (posedge clk) begin
        if (rst) begin
            count_out <= {DEPTH{1'b0}};
        end
        else begin
            if (en) 
                count_out <= count_out[DEPTH-1]? {count_out[DEPTH-2:0], 1'b0}: {count_out[DEPTH-2:0], 1'b1};
            else
                count_out <= count_out;
        end
    end
endmodule