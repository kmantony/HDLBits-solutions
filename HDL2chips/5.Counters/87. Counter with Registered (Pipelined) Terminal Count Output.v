module counter_tc_reg #(
    parameter WIDTH = 4
)(
    input                      clk,
    input                      rst,
    input                      en,
    output reg   [WIDTH-1:0]   count,
    output reg                 tc
);
    // Implement Counter with Registered (Pipelined) Terminal Count Output
    always @ (posedge clk) begin
        if (rst) begin
            count <= {WIDTH{1'b0}};
            tc <= 1'b0;
        end
        else if (en) begin
            count <= count + 1;
        	tc <= (count == {WIDTH{1'b1}});
        end
    end
endmodule