module counter_updown #(
    parameter WIDTH = 4
)(
    input                      clk,
    input                      rst,
    input                      en,
    input                      dir,
    output reg   [WIDTH-1:0]   count
);
    // Implement Parameterized Up/Down Counter
    always @ (posedge clk) begin
        if (rst) begin
            count <= {WIDTH{1'b0}};
        end
        else begin
            if (en) begin
                if (dir)
                    count <= count + 1;
                else 
                    count <= count - 1;
            end
        end
    end
endmodule