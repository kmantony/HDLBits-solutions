module counter_tc #(
    parameter WIDTH = 4
)(
    input                      clk,
    input                      rst,
    input                      en,
    output reg   [WIDTH-1:0]   count,
    output                     tc
);
    // Implement Terminal Count (TC) Flag Generation
    always @ (posedge clk) begin
        if (rst) begin
            count <= {WIDTH{1'b0}};
        end
        else begin
            if (en)
                count <= count + 1;
        end
    end
    assign tc = (count == {WIDTH{1'b1}});
endmodule