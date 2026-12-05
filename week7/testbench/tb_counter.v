`timescale 1ns/1ps

module tb_counter;
    reg clk;
    reg reset;
    wire [3:0] count;
    integer i;

    counter dut (.clk(clk), .reset(reset), .count(count));

    always #5 clk = ~clk;

    initial begin
        clk = 1'b0;
        reset = 1'b1;

        @(posedge clk);
        #1;
        if (count !== 4'd0) begin
            $display("FAIL: synchronous reset, expected 0 got %0d", count);
            $finish;
        end

        @(negedge clk);
        reset = 1'b0;
        for (i = 1; i <= 16; i = i + 1) begin
            @(posedge clk);
            #1;
            if (count !== (i % 16)) begin
                $display("FAIL: step %0d, expected %0d got %0d", i, i % 16, count);
                $finish;
            end
        end

        @(negedge clk);
        reset = 1'b1;
        @(posedge clk);
        #1;
        if (count !== 4'd0) begin
            $display("FAIL: reset after counting, expected 0 got %0d", count);
            $finish;
        end

        $display("PASS: synchronous reset, 16 increments including 15-to-0 wrap, and reset after counting");
        $finish;
    end
endmodule
