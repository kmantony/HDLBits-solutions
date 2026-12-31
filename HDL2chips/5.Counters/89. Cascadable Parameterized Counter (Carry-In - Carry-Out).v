module counter_cascade #(
    parameter WIDTH = 4
)(
    input                      clk,
    input                      rst,
    input                      cin,
    output reg   [WIDTH-1:0]   count,
    output                     cout
);
    // Implement Cascadable Parameterized Counter (Carry-In / Carry-Out)
    always @ (posedge clk) begin
        if (rst) 
            count <= {WIDTH{1'b0}};
        else if (cin)
            count <= count + 1;
    end
    assign cout = (count=={WIDTH{1'b1}});
endmodule