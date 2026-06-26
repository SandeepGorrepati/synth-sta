# Synthesis + STA: Yosys → OpenSTA

RTL synthesized to a gate-level netlist with **Yosys**, with area/cell reporting and a
longest-path (logic-depth) timing proxy — plus a ready **OpenSTA** script/SDC for
ns-accurate **static timing analysis** sign-off.

## Results (reproducible)
- Yosys synthesis of `alu8`: **243 cells (29 DFFs)**, longest combinational path **20 logic levels**.
- Gate-level netlist generated: `syn/alu8_netlist.v`.
- See `syn/synthesis_summary.txt` and `syn/area_report.txt`.

## What it demonstrates
- **RTL synthesis**: elaboration → optimization → technology mapping (`abc`) → netlist.
- **Area/resource analysis**: cell counts and breakdown.
- **Timing**: logic-depth proxy now (Yosys `ltp`), and a full **OpenSTA** flow
  (clock constraint via SDC, `report_checks`, WNS/TNS) for real setup/hold slack.

## Files
```
rtl/alu8.v               8-bit registered ALU (real adder/sub critical path)
syn/synth.ys             Yosys synthesis script
syn/tiny.lib             minimal example Liberty
syn/alu8_netlist.v       synthesized gate-level netlist
syn/synthesis_summary.txt / area_report.txt   reports
sta/run_sta.tcl          OpenSTA timing script
sta/alu8.sdc             timing constraints (500 MHz example)
```

## Run it (Ubuntu 22.04)
```bash
# synthesis (Yosys)
sudo apt-get install -y yosys
yosys syn/synth.ys

# static timing analysis (OpenSTA) — use a real Liberty (e.g. your Sky130 .lib)
# install OpenSTA (build from github.com/parallaxsw/OpenSTA) then:
LIB=/path/to/sky130_fd_sc_hd__tt_025C_1v80.lib sta -no_init -f sta/run_sta.tcl
```

## Extend it
- Sweep the clock period in the SDC to find max frequency (WNS → 0).
- Synthesize your RV32I pipeline and report critical path per pipe stage.
- Add multicycle/false-path exceptions; compare pre/post-optimization timing.

> Honest scope: Yosys + OpenSTA is the open-source synthesis/STA flow. Commercial
> Design Compiler / PrimeTime go further, but you can speak to synthesis, mapping,
> area, critical path, SDC constraints, and WNS/TNS from this.
