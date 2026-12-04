module shift_ring #(
    parameter DEPTH = 4
)(
    input                      clk,
    input                      rst,
    input                      en,
    input                      dir,
    output reg   [DEPTH-1:0]   parallel_out
);
    // Implement Circular / Ring Shift Register
    always @ (posedge clk) begin
        if (rst)
            parallel_out <= {{DEPTH-1{1'b0}},1'b1};
        else begin
            if (en)
                parallel_out <= dir? {parallel_out[DEPTH-2:0],parallel_out[DEPTH-1]}: {parallel_out[0],parallel_out[DEPTH-1:1]} ;
            else
                parallel_out <= parallel_out;
        end
    end
endmodule