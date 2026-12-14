# Registered-ALU synthesis and timing exploration

**Supporting tooling exercise:** an 8-bit registered ALU, Yosys synthesis reports,
a logic-depth estimate and an OpenSTA script. This is separate from the
[32-bit combinational synthesis/equivalence project](https://github.com/SandeepGorrepati/rtl-to-gdsii-openroad-flow).

## What this repository contains

- `rtl/alu8.v`: an 8-bit ALU with input/output registers.
- `syn/synth.ys`: Yosys synthesis flow.
- `syn/alu8_netlist.v`: committed generated netlist.
- `syn/synthesis_summary.txt` and `syn/area_report.txt`: captured synthesis reports.
- `sta/run_sta.tcl` and `sta/alu8.sdc`: an OpenSTA script and example constraints.
- `syn/tiny.lib`: a minimal example library.

## Reported scope

The historical synthesis summary reports **243 cells, including 29 DFFs**, and
a longest combinational path of **20 logic levels**. These are tool-dependent
synthesis statistics. Cell counts are not physical area, and logic depth is not
delay in nanoseconds.

## Mapped timing experiment

Run the generic synthesis exercise with `yosys syn/synth.ys`. For timing, use a separate mapped build from the repository root. Supply the absolute path to the Sky130 HD typical library.

```bash
LIB=/absolute/path/sky130_fd_sc_hd__tt_025C_1v80.lib bash sta/mapped.sh
```

The script maps flops and logic with the same Liberty file used by OpenSTA. It writes the mapped netlist and timing transcript under build/. A successful run verifies report generation. Inspect slack separately.

With Yosys 0.71+230 (f144d5186), OpenSTA 2.0.17 and Sky130 HD TT 25 C 1.80 V, a 2 ns ideal clock and 0.3 ns input/output delays produced **setup WNS −0.59 ns and TNS −1.81 ns**. The worst register path missed by 0.587 ns. The 500 MHz target fails. These are pre-layout estimates at one corner without extracted interconnect, realistic external loading or hold closure. Reset is modeled as an input with the same delay.

Liberty SHA-256: `ec0e1067a35c8bf20b11e58d1e8ac53326067e4dac84a125cc1b917a3518d0d9`.

## How this differs from the other synthesis project

| Repository | Design | Main purpose |
|---|---|---|
| This `synth-sta` exercise | 8-bit registered ALU | Synthesis statistics and timing-flow exploration |
| [`rtl-to-gdsii-openroad-flow`](https://github.com/SandeepGorrepati/rtl-to-gdsii-openroad-flow) | 32-bit combinational ALU | Independent RTL/netlist oracle simulation and formal combinational equivalence |

Neither project is presented as completed physical implementation or production
signoff. The existing repository names and URLs are preserved.
