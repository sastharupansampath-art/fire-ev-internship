# Fire EV Week 7 VLSI Practical

This submission contains the Week 7 RTL, simulation evidence, generic Yosys synthesis results, and selected final OpenLane outputs for a synchronous 4-bit counter and a parameterized cell over-voltage comparator.

## Design and verification

- `rtl/counter.v` implements the 4-bit synchronous counter with reset and wraparound.
- `rtl/overvoltage.v` asserts the flag only when the measured code is strictly greater than the threshold.
- `testbench/` contains the corresponding testbenches; `simulation/` contains their VCD traces.
- `synthesis/` contains the generic Yosys netlist and synthesis report for the over-voltage comparator.

## Physical-design results

`openlane/` contains the counter configuration, pin order and timing constraints. `openlane/final/` contains the final GDSII, DEF, LEF, mapped netlist, and post-route netlist. `openlane/reports/` contains the post-route STA summary and selected DRC, LVS and antenna reports. The STA summary records zero setup and hold violations; the KLayout DRC report records zero rule violations; the antenna report has no violating nets or pins. The LVS report records matching cell pin lists; consult the report for detailed physical-cell comparisons.

## Documentation

`documentation/FireEV_Week7_Weekly_Review.pdf` is the final review report. The two PNGs are GTKWave screenshots of the counter and over-voltage VCD traces.

The source project did not contain a DOCX version of the report. This submission preserves the available final PDF and does not claim an editable DOCX is present.

## Manifest

`manifest.csv` lists every file in this folder and its size in bytes, including the manifest itself.
