// Combinational digital protection logic for an ADC cell-voltage code.
// The ADC and analogue front end are external to this module.
module bms_cell_protection #(
    parameter WIDTH = 8
) (
    input  wire [WIDTH-1:0] measured_code,
    input  wire [WIDTH-1:0] uv_threshold,
    input  wire [WIDTH-1:0] ov_threshold,
    output wire             under_voltage,
    output wire             over_voltage,
    output wire             normal_operation,
    output wire             fault,
    output wire             threshold_invalid
);
    // Invalid configuration has priority: report the configuration fault,
    // but do not classify the measurement as UV or OV using inverted limits.
    assign threshold_invalid = (uv_threshold > ov_threshold);

    // Strict inequalities make each valid boundary code part of the normal band.
    assign under_voltage = !threshold_invalid && (measured_code < uv_threshold);
    assign over_voltage  = !threshold_invalid && (measured_code > ov_threshold);

    // A valid code inside the inclusive interval is normal; equality of both
    // thresholds therefore admits exactly that one code as normal.
    assign normal_operation = !threshold_invalid &&
                              (measured_code >= uv_threshold) &&
                              (measured_code <= ov_threshold);

    // Any protection condition or invalid threshold configuration is a fault.
    assign fault = under_voltage || over_voltage || threshold_invalid;
endmodule
