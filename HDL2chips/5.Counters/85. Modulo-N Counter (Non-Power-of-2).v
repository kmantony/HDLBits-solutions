module counter_mod_n #(
    parameter WIDTH = 4,
    parameter MOD_VALUE = 6
)(
    input                      clk,
    input                      rst,
    input                      en,
    output reg   [WIDTH-1:0]   count
);
    // Implement Modulo-N Counter (Non-Power-of-2)
    always @ (posedge clk) begin
        if (rst) begin
            count <= {WIDTH{1'b0}};
        end
        else if (en) begin
            if (count == MOD_VALUE -1)
                count <= {WIDTH{1'b0}};
            else 
                count <= count + 1;
        end 
    end
endmodule