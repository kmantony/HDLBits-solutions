module shift_lfsr_seed #(
    parameter DEPTH = 4
)(
    input                      clk,
    input                      rst,
    input                      load,
    input                      en,
    input        [DEPTH-1:0]   seed_in,
    output reg   [DEPTH-1:0]   lfsr_out
);
    // Implement LFSR-Based Pseudo-Random Pattern Generator with Seed Load
    wire feedback_bit;
    assign feedback_bit = lfsr_out[DEPTH-1] ^ lfsr_out[DEPTH-2];
    always @ (posedge clk) begin
        if (rst) begin
            lfsr_out <= {DEPTH{1'b0}};
        end
        else begin
            if (load)
                lfsr_out <= seed_in;
            else
                lfsr_out <= en? {lfsr_out[DEPTH-2:0], feedback_bit} : lfsr_out;
        end
    end
endmodule