#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
test -r "${LIB:?Set LIB to a readable Sky130 HD Liberty file}"
mkdir -p build
yosys -p "read_verilog rtl/alu8.v; synth -top alu8 -noabc; dfflibmap -liberty \"$LIB\"; abc -liberty \"$LIB\"; clean; stat -liberty \"$LIB\"; write_verilog -noattr -noexpr build/alu8_mapped.v"
# Some OpenSTA versions return zero even after Tcl errors.
sta -no_init -exit sta/run_sta.tcl 2>&1 | tee build/sta.log
if grep -Ei '^(Error|Warning):' build/sta.log; then exit 1; fi
grep -q '^Startpoint:' build/sta.log
grep -Eq '^wns +-?[0-9]' build/sta.log
grep -Eq '^tns +-?[0-9]' build/sta.log
