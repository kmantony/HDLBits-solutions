module shift_lfsr_galois #(
    parameter DEPTH = 4
)(
    input                      clk,
    input                      rst,
    input                      en,
    output reg   [DEPTH-1:0]   lfsr_out
);
    // Implement Galois LFSR (Distributed Feedback Architecture)
    always @ (posedge clk) begin
        if (rst) 
            lfsr_out <= {{DEPTH-1{1'b0}},1'b1};
        else 
            lfsr_out <= en? {lfsr_out[0],(lfsr_out[3]^lfsr_out[0]),lfsr_out[DEPTH-2:1]}:lfsr_out;
    end
endmodule