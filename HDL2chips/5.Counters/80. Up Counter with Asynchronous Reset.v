module counter_async_rst #(
    parameter WIDTH = 4
)(
    input                      clk,
    input                      rst,
    input                      en,
    output reg   [WIDTH-1:0]   count
);
    // Implement Up Counter with Asynchronous Reset
    always @ (posedge clk, posedge rst) begin
        if (rst) begin
            count <= {WIDTH{1'b0}};
        end
        else begin
            if (en)
                count <= count + 1;
        end
    end
endmodule