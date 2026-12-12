#!/usr/bin/env bash
# Run the existing Week 8 self-checking testbench in a fresh isolated directory.
# The project RTL, tests, saved VCDs, synthesis outputs, and reports are read-only here.
set -Eeuo pipefail

DEMO_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
WEEK8_DIR="$(cd -- "$DEMO_DIR/.." && pwd)"

missing=0
for tool in iverilog vvp; do
    if command -v "$tool" >/dev/null 2>&1; then
        printf 'FOUND required tool: %s (%s)\n' "$tool" "$(command -v "$tool")"
    else
        printf 'MISSING required tool: %s\n' "$tool" >&2
        missing=1
    fi
done
for tool in yosys gtkwave; do
    if command -v "$tool" >/dev/null 2>&1; then
        printf 'FOUND optional demo tool: %s (%s)\n' "$tool" "$(command -v "$tool")"
    else
        printf 'NOTICE optional demo tool unavailable: %s\n' "$tool"
    fi
done
if (( missing != 0 )); then
    echo 'DEMO ABORTED: install Icarus Verilog (iverilog and vvp) and retry.' >&2
    exit 127
fi

RTL="$WEEK8_DIR/rtl/bms_cell_protection.v"
TB="$WEEK8_DIR/testbench/tb_bms_cell_protection.v"
[[ -r "$RTL" ]] || { echo "Missing RTL source: $RTL" >&2; exit 2; }
[[ -r "$TB" ]] || { echo "Missing testbench: $TB" >&2; exit 2; }

mkdir -p "$DEMO_DIR/runs"
RUN_DIR="$(mktemp -d "$DEMO_DIR/runs/run_$(date +%Y%m%d_%H%M%S)_XXXXXX")"
mkdir -p "$RUN_DIR/simulation"
TRANSCRIPT="$RUN_DIR/demo_transcript.log"
COMPILE_LOG="$RUN_DIR/compile.log"
SIMULATOR="$RUN_DIR/tb_bms_cell_protection.vvp"

printf '\nWeek 8 BMS protection live demonstration\n'
printf 'RTL:        %s\nTestbench:  %s\nRun output: %s\n\n' "$RTL" "$TB" "$RUN_DIR"

if ! iverilog -g2012 -Wall -s tb_bms_cell_protection -o "$SIMULATOR" "$RTL" "$TB" >"$COMPILE_LOG" 2>&1; then
    cat "$COMPILE_LOG" >&2
    echo 'DEMO RESULT: FAIL (Icarus compilation failed)' | tee "$TRANSCRIPT"
    exit 1
fi
if [[ -s "$COMPILE_LOG" ]]; then
    cat "$COMPILE_LOG"
else
    echo 'Icarus compile completed without diagnostics.'
fi

set +e
(cd "$RUN_DIR" && vvp "$SIMULATOR") 2>&1 | tee "$TRANSCRIPT"
sim_status=${PIPESTATUS[0]}
set -e
if (( sim_status != 0 )); then
    printf 'DEMO RESULT: FAIL (vvp exit status %d)\n' "$sim_status" | tee -a "$TRANSCRIPT"
    printf 'Transcript: %s\n' "$TRANSCRIPT"
    exit "$sim_status"
fi
if ! grep -q '^OVERALL RESULT: PASS$' "$TRANSCRIPT"; then
    echo 'DEMO RESULT: FAIL (testbench did not report its overall PASS)' | tee -a "$TRANSCRIPT"
    printf 'Transcript: %s\n' "$TRANSCRIPT"
    exit 1
fi
printf '\nDEMO RESULT: PASS\nTranscript: %s\nRun-specific VCD: %s\n' "$TRANSCRIPT" "$RUN_DIR/simulation/bms_cell_protection.vcd"
