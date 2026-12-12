# Seven-Minute Mentor Demonstration Script

This script is paced for approximately seven minutes. Keep the terminal, RTL editor, GTKWave, and report ready before starting. The original simulation and synthesis artifacts are preserved; `run_demo.sh` runs the actual RTL and self-checking testbench in a fresh directory.

## 0:00–0:40 | Opening and project boundary

**Show:** Title page of `week8/documentation/week8_report.pdf`.

**Say:** “My Week 8 capstone is a parameterized digital protection block for an ADC code representing a battery-cell measurement. It detects under-voltage, over-voltage, normal operation, and invalid threshold configuration. The implemented boundary begins at the ADC's digital output. The battery, analogue front end, ADC, MCU response, and power disconnect are outside this RTL. This is a verified digital subsystem, not a production-ready BMS.”

## 0:40–1:25 | Architecture

**Show:** `week8/documentation/figures/bms_architecture.png` or the matching architecture figure in the report.

**Say:** “The cell voltage is conditioned by external analogue sensing hardware, then digitized by an ADC. The Verilog compares the resulting code to two programmable thresholds. Its outputs can be interpreted by an MCU or external protection controller. AFE and ADC accuracy determine how closely the code corresponds to actual cell voltage; the RTL only operates on codes.”

## 1:25–2:20 | RTL behavior

**Show:** `week8/rtl/bms_cell_protection.v`.

**Say:** “The default width is eight bits, and the parameter can change it. The under-voltage and over-voltage comparisons are strict, so equality with either valid threshold is normal. Normal operation covers the inclusive interval. If UV is greater than OV, `threshold_invalid` asserts and becomes a fault; measured UV and OV are held low so a bad configuration is not mislabeled as a measurement fault. The outputs are combinational: there is no filtering, hysteresis, or fault latch in this version.”

## 2:20–3:20 | Verification and directed tests

**Show:** Run `cd week8/demo && ./run_demo.sh` in a terminal. Point to each named PASS line.

**Say:** “This command compiles the existing RTL and self-checking testbench. It runs in a new timestamped folder, so it leaves the original project outputs alone. The directed cases include below UV, exactly at UV, a normal code, exactly at OV, above OV, equal thresholds, invalid threshold order, and the minimum and maximum codes. The testbench checks all five outputs against a separate decision-tree reference model.”

**Show:** The lines for `below UV threshold`, `equal to UV threshold`, `inside normal range`, `equal to OV threshold`, `above OV threshold`, and `invalid thresholds`.

## 3:20–4:00 | Coverage and simulation result

**Show:** The end of the demo terminal output, then the transcript path printed by the script.

**Say:** “Beyond those directed examples, the testbench exhausts all 256 possible measured codes for a valid threshold band, checks all codes for the full-range valid configuration, and sweeps invalid configurations. The recorded result is 587 passed comparisons and zero failures. A mismatch makes the simulator exit nonzero and the demo script reports failure.”

## 4:00–5:00 | Waveform interpretation

**Show:** Open `week8/simulation/protection_states.vcd` in GTKWave. Add `measured_code`, both thresholds, UV, normal, OV, fault, and `threshold_invalid`; zoom to fit.

**Say:** “The trace applies four input states. First, measured code 25 is below UV 50, so UV and fault are high. Next, code 125 is within 50 through 200, so normal is high and fault is low. Then code 220 is above OV 200, so OV and fault are high. Finally UV becomes 210 while OV remains 200. That configuration is invalid: the invalid flag and fault rise, and the three measurement classifications remain low.”

## 5:00–5:55 | Synthesis evidence

**Show:** `week8/synthesis/synthesis_report.txt`, then `week8/synthesis/bms_cell_protection_netlist.v`. Optionally show the last Yosys `check` entries in `week8/logs/netlist_check.log`.

**Say:** “Yosys 0.33 performed generic synthesis and reported 116 generic logic cells. The generated netlist was read back, and structural checking reported zero problems. These are generic Yosys cells, not a SKY130 mapped area or physical-design result. The Week 7 OpenLane run is separate; I did not rerun it for this combinational Week 8 block.”

## 5:55–6:35 | Report and limitations

**Show:** `week8/documentation/week8_report.pdf`, then point to its limitations and future-work section.

**Say:** “The report records the architecture, behavior, test evidence, and synthesis boundary. The design does not model the analogue chain, guarantee threshold accuracy, or take an action to protect a physical cell. Hysteresis, filtering, calibration, fault latching, and system-level safe response are future work; they are not claimed as implemented.”

## 6:35–7:00 | Close

**Say:** “The main result is a small, deterministic protection decision block with explicit threshold validation and boundary behavior, supported by exhaustive 8-bit code checks and a structurally checked generic netlist. The key integration question is how the real AFE and ADC scale physical cell voltage into calibrated threshold codes, and how the external controller responds to each status.”
