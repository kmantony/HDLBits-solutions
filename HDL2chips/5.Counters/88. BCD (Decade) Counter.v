module bcd_counter (
    input            clk,
    input            rst,
    input            en,
    output reg [3:0] count,
    output           cout
);
    // Implement BCD (Decade) Counter
    always @ (posedge clk) begin
        if (rst) begin
            count <= 4'b0000;
        end
        else if (en) begin
            if (cout == 1)
                count <= 4'b0000;
            else
                count <= count + 1;
        end
    end
    assign cout = (count == 4'b1001);
endmodule