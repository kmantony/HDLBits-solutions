module counter_step #(
    parameter WIDTH = 4
)(
    input                      clk,
    input                      rst,
    input                      en,
    input                      dir,
    input        [WIDTH-1:0]   step,
    output reg   [WIDTH-1:0]   count
);
    // Implement Parameterized Counter with Configurable Step Size
    always @ (posedge clk) begin
        if (rst)
            count <= {WIDTH{1'b0}};
        else if (en)
            count <= dir? count + step : count - step;
    end
endmodule