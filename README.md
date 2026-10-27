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

A timing script and example clock constraint are provided, but their presence
does not establish a successful mapped-library STA run, WNS/TNS result,
500 MHz operation, setup/hold closure or signoff. Use a compatible mapped netlist,
Liberty library and constraints before interpreting any timing result.

## Reproduce

Install Yosys and run from the repository root:

```bash
yosys syn/synth.ys
```

For timing exploration, install OpenSTA, map the design to the intended cell
library, check that the netlist's cells exist in that library, and supply the
library path:

```bash
LIB=/path/to/compatible/library.lib sta -no_init -f sta/run_sta.tcl
```

Inspect warnings, unresolved cells, clocks and constrained endpoints before using
the reports. The example command is a starting point, not evidence that the
committed generic netlist is timing-compatible with an arbitrary Sky130 library.

## How this differs from the other synthesis project

| Repository | Design | Main purpose |
|---|---|---|
| This `synth-sta` exercise | 8-bit registered ALU | Synthesis statistics and timing-flow exploration |
| [`rtl-to-gdsii-openroad-flow`](https://github.com/SandeepGorrepati/rtl-to-gdsii-openroad-flow) | 32-bit combinational ALU | Independent RTL/netlist oracle simulation and formal combinational equivalence |

Neither project is presented as completed physical implementation or production
signoff. The existing repository names and URLs are preserved.
