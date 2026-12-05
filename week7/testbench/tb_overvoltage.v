`timescale 1ns/1ps

module tb_overvoltage;
    reg  [7:0] measured_code;
    reg  [7:0] threshold_code;
    wire       over_voltage;

    integer failures;

    overvoltage #(.WIDTH(8)) dut (
        .measured_code(measured_code),
        .threshold_code(threshold_code),
        .over_voltage(over_voltage)
    );

    task check_case;
        input [8*40-1:0] case_name;
        input [7:0] measured;
        input [7:0] threshold;
        input expected;
        begin
            measured_code = measured;
            threshold_code = threshold;
            #1; // Allow the combinational comparator to settle.
            if (over_voltage === expected)
                $display("PASS: %0s (measured=%0d threshold=%0d flag=%b)",
                         case_name, measured, threshold, over_voltage);
            else begin
                $display("FAIL: %0s (measured=%0d threshold=%0d expected=%b got=%b)",
                         case_name, measured, threshold, expected, over_voltage);
                failures = failures + 1;
            end
        end
    endtask

    initial begin
        failures = 0;
        measured_code = 0;
        threshold_code = 0;
        $dumpfile("simulation/overvoltage.vcd");
        $dumpvars(0, tb_overvoltage);

        // These are illustrative digital codes, not real battery thresholds.
        check_case("below threshold", 8'd90, 8'd100, 1'b0);
        check_case("equal to threshold", 8'd100, 8'd100, 1'b0);
        check_case("above threshold", 8'd110, 8'd100, 1'b1);

        if (failures == 0)
            $display("OVERALL RESULT: PASS (3 cases)");
        else
            $display("OVERALL RESULT: FAIL (%0d failing case(s))", failures);
        $finish;
    end
endmodule
