# Week 8 BMS Protection Demonstration Guide

All paths below are based on the inspected Week 8 tree. Start commands from the repository root unless a command says otherwise.

## 1. Start the demonstration

```bash
cd ~/fire-ev-internship/week8/demo
./run_demo.sh
```

The script checks for `iverilog` and `vvp` (required), reports whether `yosys` and `gtkwave` are available, compiles the existing Week 8 RTL and self-checking testbench, then runs it. The run uses a unique directory under `week8/demo/runs/`, so it does not overwrite the project's existing simulation binaries, VCDs, logs, synthesis outputs, or reports. The live output should finish with `SUMMARY: passed=587 failed=0` and `OVERALL RESULT: PASS`.

Each execution saves the test output to a unique transcript:

```text
week8/demo/runs/run_<date-time>_<unique>/demo_transcript.log
```

The compile log and run-specific VCD are saved beside it (`compile.log` and `simulation/bms_cell_protection.vcd`). The project's original VCDs remain at `week8/simulation/`.

## 2. Open the RTL source

From the repository root:

```bash
less week8/rtl/bms_cell_protection.v
```

Or open it in VS Code:

```bash
code week8/rtl/bms_cell_protection.v
```

The top module is `bms_cell_protection`, with an 8-bit default `WIDTH` parameter. It compares the ADC code against UV and OV codes, and gates UV/OV classification off if the thresholds are inverted.

## 3. Open the waveform in GTKWave

From the repository root:

```bash
gtkwave week8/simulation/protection_states.vcd
```

This saved short trace shows four 10 ns states: UV, normal, OV, and invalid thresholds. To inspect the exhaustive testbench trace instead:

```bash
gtkwave week8/simulation/bms_cell_protection.vcd
```

In GTKWave, expand `tb_waveform` in the left signal tree for the short trace and add these signals (select them, then click **Append** or drag them into the waveform pane):

- `measured_code`
- `uv_threshold`
- `ov_threshold`
- `under_voltage`
- `normal_operation`
- `over_voltage`
- `fault`
- `threshold_invalid`

Use **Zoom Fit** to see all four intervals. The input code and thresholds are unsigned; GTKWave may initially display vectors in binary. Right-click a vector and choose **Data Format → Decimal** if decimal values are easier to present. Expected sequence: UV at code 25; normal at 125; OV at 220; then invalid configuration when UV is changed to 210 while OV stays 200. With invalid thresholds, UV, OV and normal are low, while `threshold_invalid` and `fault` are high.

## 4. Open synthesis evidence

From the repository root, view the Yosys summary and generated generic netlist:

```bash
less week8/synthesis/synthesis_report.txt
less week8/synthesis/bms_cell_protection_netlist.v
```

The full original synthesis transcript and netlist re-read check are:

```bash
less week8/logs/yosys_synthesis.log
less week8/logs/netlist_check.log
```

Recorded result: Yosys 0.33 generated 116 generic cells, and the netlist structural check reported zero problems. This is generic synthesis, not SKY130 technology mapping or physical implementation.

## 5. Locate the final report

```bash
ls -lh week8/documentation/week8_report.pdf week8/documentation/week8_report.docx
```

The report's source HTML and supporting figures are also under `week8/documentation/`.

A saved GTKWave screenshot of the exhaustive testbench VCD is available at `week8/documentation/gtkwave_exhaustive_testbench.png`.
