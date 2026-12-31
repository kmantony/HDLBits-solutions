module ring_counter #(
    parameter WIDTH = 4
)(
    input                    clk,
    input                    rst,
    input                    en,
    output reg [WIDTH-1:0]   count
);
    // Self-Recovering Ring Counter (One-Hot Sequencer)
    always @(posedge clk) begin
        if (rst)
            count <= {{(WIDTH-1){1'b0}}, 1'b1};
        else if (en) begin
            if ((count != {WIDTH{1'b0}}) && ((count & (count - 1'b1)) == {WIDTH{1'b0}}))
                count <= {count[WIDTH-2:0], count[WIDTH-1]};
            else
                count <= {{(WIDTH-1){1'b0}}, 1'b1};
        end
    end
endmodule
