module counter_priority #(
    parameter WIDTH = 4
)(
    input                      clk,
    input                      rst,
    input                      load,
    input                      en,
    input        [WIDTH-1:0]   data_in,
    output reg   [WIDTH-1:0]   count
);
    // Implement Counter with Priority-Encoded Load, Enable, and Reset
    always @(posedge clk, posedge rst) begin
        if (rst) 
            count <= {WIDTH{1'b0}};
        else if (load)
            count <= data_in;
        else if (en)
            count <= count + 1;
    end
endmodule