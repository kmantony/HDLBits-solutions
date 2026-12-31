module counter_up #(
    parameter WIDTH = 4
)(
    input                      clk,
    input                      rst,
    input                      en,
    output reg   [WIDTH-1:0]   count
);
    // Implement Parameterized Up Counter
    always @ (posedge clk) begin
        if (rst) begin
            count <= {WIDTH{1'b0}};
        end
        else begin
            if (en)
                count <= count + 1;
        end
    end
endmodule