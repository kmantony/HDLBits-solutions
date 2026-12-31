module counter_saturate #(
    parameter WIDTH = 4,
    parameter MAX_VALUE = 12
)(
    input                      clk,
    input                      rst,
    input                      en,
    input                      dir,
    output reg   [WIDTH-1:0]   count
);
    // Implement Counter with Saturation (Clamp at Max/Min)
    always @ (posedge clk) begin
        if (rst)
            count <= {WIDTH{1'b0}};
        else if (en) begin
            if (count == MAX_VALUE)
                count <= dir? count : count - 1;
            else if (count == {WIDTH{1'b0}})
                count <= dir? count + 1 : count;
            else
                count <= dir? count + 1 : count - 1;
        end
    end
endmodule