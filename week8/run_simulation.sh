#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
iverilog -g2012 -Wall -s tb_bms_cell_protection -o simulation/tb_bms_cell_protection.vvp rtl/bms_cell_protection.v testbench/tb_bms_cell_protection.v > logs/iverilog_compile.log 2>&1
vvp simulation/tb_bms_cell_protection.vvp | tee logs/simulation_transcript.log
