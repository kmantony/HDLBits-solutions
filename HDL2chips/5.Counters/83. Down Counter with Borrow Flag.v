module counter_down_borrow #(
    parameter WIDTH = 4
)(
    input                      clk,
    input                      rst,
    input                      en,
    output reg   [WIDTH-1:0]   count,
    output                     borrow
);
    // Implement Down Counter with Borrow Flag
    always @ (posedge clk) begin
        if (rst) begin
            count <= {WIDTH{1'b1}};
        end
        else begin
            if (en) begin
                if (count == {WIDTH{1'b0}})
                    count <= {WIDTH{1'b1}};
                else 
                    count <= count - 1;
            end
        end
    end
    assign borrow =  (count == {WIDTH{1'b0}});
endmodule