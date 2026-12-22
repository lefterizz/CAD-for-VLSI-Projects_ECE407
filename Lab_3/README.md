# Laboratory Exercise 3 – RTL Simulation and Logic Synthesis

## Register Simulation

The testbench drives an eight-bit register and a single flip-flop with the same clock and clear signals. At 75 ns, clear goes high between rising edges. Both stored values should clear before the next rising edge at 90 ns.

## Multiplier Synthesis

[Mult8](material/Mult8.vhd) multiplies two four-bit inputs and stores the product in an eight-bit register. The control unit checks the low bit of the shifting operand to decide when to add the other operand to the running sum.

Generic synthesis builds the logic. Technology mapping selects cells from the library to implement it. Compare the gate reports for these two stages separately from the low, medium and high effort trials, which vary the generic synthesis effort.

---

## Running

Start in `Lab_3/`. Launch each simulation separately. Add the signals to the waveform before running for the indicated time, then close Xcelium before starting another test.

### Register and flip-flop (140 ns)

```bash
xrun -v93 material/DFFClr.vhd material/Register8.vhd test_Register8.vhd -top test_Register8 -access +rwc -gui
```


Check the [cell library path](../README.md#external-library-for-synthesis) before launching Genus.

The first run produces `Mult8_gen.v` and `Mult8_map.v` in the same session. Each effort trial starts a fresh session and writes separate reports. Save the generic netlist before the next trial if you want to keep it, since each trial writes `Mult8_gen.v`.

### Generic synthesis and technology mapping

```bash
genus -gui
```

In the terminal of Genus

```tcl
source script_gen.tcl
source script_map.tcl
exit
```

### Low effort

```bash
genus -gui
```

In the terminal of Genus

```tcl
source script_gen_low.tcl
exit
```

### Medium effort

```bash
genus -gui
```

In the terminal of Genus

```tcl
source script_gen_medium.tcl
exit
```

### High effort

```bash
genus -gui
```

In the terminal of Genus

```tcl
source script_gen_high.tcl
exit
```

---

## Folder Contents

- [test_Register8.vhd](test_Register8.vhd): register stimulus. The associated RTL is in [material](material/).
- [script_gen.tcl](script_gen.tcl) and [script_map.tcl](script_map.tcl): generic synthesis and technology mapping for `Mult8`.
- [Low](script_gen_low.tcl), [medium](script_gen_medium.tcl), and [high](script_gen_high.tcl) effort variants.
