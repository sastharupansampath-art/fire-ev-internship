// Combinational cell over-voltage comparator.
// The inputs are digital codes. Example testbench values are illustrative
// only; they are not real battery voltages or safety thresholds.
module overvoltage #(
    parameter WIDTH = 8
) (
    input  wire [WIDTH-1:0] measured_code,
    input  wire [WIDTH-1:0] threshold_code,
    output wire             over_voltage
);
    // Assert only when the measured code is strictly greater than threshold.
    assign over_voltage = (measured_code > threshold_code);
endmodule
