module pipo_shift_param #(
    parameter WIDTH = 4,
    parameter DEPTH = 3
)(
    input                      clk,
    input                      rst,
    input                      en,
    input       [WIDTH-1:0]    p_in,
    output wire [WIDTH-1:0]    p_out
);
    // Implement Parameterized PIPO Shift Register with Shift Enable
    reg [WIDTH-1:0] stage [DEPTH-1:0];
    integer i;
    always @ (posedge clk) begin
        if (rst) begin
            for (i=0; i<=DEPTH-1; i++)
                stage[i] <= {WIDTH{1'b0}};
        end
        else begin
            for (i=0; i<=DEPTH-1; i++) begin
                if (i==0)
                    stage[i] <= en? p_in : stage[i];
                else
                    stage[i] <= en? stage[i-1]: stage[i];
            end
        end
    end
    assign p_out = stage[DEPTH-1];
endmodule