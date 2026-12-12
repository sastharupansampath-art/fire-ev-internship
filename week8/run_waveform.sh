#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
iverilog -g2012 -Wall -s tb_waveform -o simulation/tb_waveform.vvp rtl/bms_cell_protection.v testbench/tb_waveform.v > logs/waveform_compile.log 2>&1
vvp simulation/tb_waveform.vvp | tee logs/waveform_transcript.log
