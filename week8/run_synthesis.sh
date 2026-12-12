#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
yosys -p 'read_verilog rtl/bms_cell_protection.v; hierarchy -check -top bms_cell_protection; proc; opt; check; synth -top bms_cell_protection; check; stat; write_verilog -noattr synthesis/bms_cell_protection_netlist.v' > logs/yosys_synthesis.log 2>&1
grep -A35 '=== bms_cell_protection ===' logs/yosys_synthesis.log > synthesis/synthesis_report.txt
yosys -p 'read_verilog synthesis/bms_cell_protection_netlist.v; hierarchy -check -top bms_cell_protection; proc; opt; check; stat' > logs/netlist_check.log 2>&1
