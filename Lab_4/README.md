# Laboratory Exercise 4 – Timing and Area in Logic Synthesis

## Part A – Mapping the c17 Benchmark

The circuit has five inputs, six NAND gates and two outputs. The experiment changes the constraints used for mapping while keeping the VHDL circuit fixed. Only Part A is included.

## Implementation Notes

The initialisation script sets the time unit to picoseconds. It defines a 100 ns clock constraint on the five input ports and a 200 ns external delay on each output. The circuit itself is combinational.

The script tells Genus to avoid `OAI21X1`. Inspect `report_gates.rpt` for the cells selected and `report_area.rpt` for their total area. The mapped design is written to `c17_PART_A_synth_map.v`.

---

## Running

Start in `Lab_4/`.

Check the [cell library path](../README.md#external-library-for-synthesis) before launching Genus.

### Part A

```bash
genus -gui
```

In the terminal of Genus

```tcl
source init_lab4_PART_A.tcl
source syn_report.tcl
exit
```

---

## Folder Contents

- [c17.vhd](material/c17.vhd) contains the benchmark circuit.
- [init_lab4_PART_A.tcl](init_lab4_PART_A.tcl) loads the design and sets the constraints.
- [syn_report.tcl](syn_report.tcl) maps the design and writes the reports.
