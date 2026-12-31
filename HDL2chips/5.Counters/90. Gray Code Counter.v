module gray_counter #(
    parameter WIDTH = 4
)(
    input                      clk,
    input                      rst,
    input                      en,
    output       [WIDTH-1:0]   gray_count
);
    // Implement Gray Code Counter
	reg [WIDTH-1:0]  binary_count;
    always @ (posedge clk) begin
        if (rst) begin
            binary_count <= {WIDTH{1'b0}};
        end
        else if (en) begin
            binary_count <= binary_count + 1;
        end   
    end
    assign gray_count = binary_count ^ {1'b0, binary_count[WIDTH-1:1]};
    //or
    //assign gray_count = binary_count ^ binary_count>>1;
    //binary_count>>1 = {1'b0, binary_count[WIDTH-1:1]}
endmodule