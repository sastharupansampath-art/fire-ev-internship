# Fire EV Week 8 Capstone

**Design and Verification of a Digital Over/Under-Voltage Protection System for Battery Management Systems Using Verilog HDL**

This project is an independent Week 8 extension and leaves the Week 7 project untouched. It implements a combinational, parameterized digital decision block. The analogue front end (AFE), ADC, battery, MCU, and any power-disconnect circuitry are outside the RTL boundary. This is an educational digital subsystem, not a complete or production-ready BMS.

## Directory guide

- `rtl/bms_cell_protection.v` - synthesizable parameterized top module (8-bit default).
- `testbench/tb_bms_cell_protection.v` - independent decision-table reference model, directed checks, and broad sweeps.
- `testbench/tb_waveform.v` - concise four-state demonstration trace.
- `simulation/` - generated VCDs and Icarus executable files.
- `logs/` - compiler, simulation, and Yosys transcripts.
- `synthesis/` - generic Yosys netlist and cell summary.
- `documentation/` - report source and visual assets.

## Run

From this directory run `./run_simulation.sh`, `./run_waveform.sh`, or `./run_synthesis.sh`. The simulation script fails on compile errors or any failed comparison; the testbench exits nonzero if a mismatch occurs. Yosys is invoked for generic synthesis only; no SKY130 mapping or Week 8 physical-design flow was run.

## Decision behavior

When `uv_threshold <= ov_threshold`, UV is asserted for `measured_code < uv_threshold`, OV for `measured_code > ov_threshold`, and normal for the inclusive interval. Equality at either limit is normal. With equal thresholds, only that one code is normal. When UV exceeds OV, `threshold_invalid` and `fault` assert, while UV, OV, and normal are all low. `fault` is combinational and deasserts when the current inputs no longer indicate a fault; it is not latched.

## Verification results

Icarus Verilog 12.0 compiled the design. The self-checking bench reports **587 passed and 0 failed**: 11 directed tests; 256 measured codes for a valid nontrivial interval; 256 codes for the full valid interval; and 64 invalid-configuration vectors. All five outputs are checked. The separately generated `protection_states.vcd` contains the UV, normal, OV, and invalid-configuration sequence used for the waveform illustration in the report.

Yosys 0.33 generic synthesis reports 116 generic cells: 59 `$_ANDNOT_`, 1 `$_AND_`, 1 `$_NAND_`, 2 `$_NOR_`, 1 `$_NOT_`, 21 `$_ORNOT_`, 8 `$_OR_`, 9 `$_XNOR_`, and 14 `$_XOR_`. The generated netlist was read back; hierarchy checking and Yosys `check` found zero problems. The re-read netlist statistics contain 193 `$and/$not/$or/$xor` generic cells after process/optimization passes. These are tool-level generic primitives, not SKY130 standard cells and not a physical area estimate.

The actual simulation VCDs are retained. The documentation folder now also contains the user-provided GTKWave capture of the exhaustive testbench VCD (`documentation/gtkwave_exhaustive_testbench.png`); the separate labeled signal plot is generated from the directed waveform testbench.

## Limits and future improvements

The block has no synchronizer, sample filtering, hysteresis, calibration, debounce, fault history, or latch. Those could be introduced with defined timing and reset requirements and separately verified. Threshold code accuracy remains dependent on the voltage divider/sensing chain, AFE, ADC reference, quantization, and calibration. The external system must define safe threshold values and safe action on a fault.
