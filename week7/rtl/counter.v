// 4-bit synchronous binary counter.
// On each rising clock edge, the counter advances by one. Because it is
// four bits wide, it naturally wraps from 15 back to 0. Reset is active high.
module counter (
    input  wire       clk,
    input  wire       reset,
    output reg  [3:0] count
);
    always @(posedge clk) begin
        if (reset)
            count <= 4'd0;
        else
            count <= count + 1'b1;
    end
endmodule
