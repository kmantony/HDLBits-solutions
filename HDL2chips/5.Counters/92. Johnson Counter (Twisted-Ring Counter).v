module johnson_counter #(
    parameter WIDTH = 4
)(
    input                      clk,
    input                      rst,
    input                      en,
    output reg   [WIDTH-1:0]   count
);
    // Implement Johnson Counter (Twisted-Ring Counter)
    always @(posedge clk) begin 
        if (rst)
            count <= {WIDTH{1'b0}};
        else if (en) 
            count <= {~count[0], count[WIDTH-1:1]};
    end
endmodule