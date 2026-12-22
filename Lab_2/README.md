# Laboratory Exercise 2 – Shift Register Simulation

## Description

The register clears as soon as `CLR` is asserted. On a rising clock edge, load takes priority over shift. With both controls low the register keeps its value.

## Implementation Notes

The internal variable changes immediately. The output follows after 0.3 ns for clear, 0.5 ns for load and 0.7 ns for shift. Zoom in around a rising edge to see the delay.

Both testbenches start with 40 ns of clear. Each eight-bit value takes one clock to load and eight clocks to shift out. The first four values shift right and the rest shift left, with zeros entering at the opposite end. Q3 uses seven values and Q6 extends the sequence to ten. Both benches define `testbench`, so compile only one at a time.

---

## Running

Start in `Lab_2/`. Launch each simulation separately. Add the signals to the waveform before running for the indicated time, then close Xcelium before starting another test.

### Q3 (1300 ns)

```bash
xrun -v93 shiftn.vhd Q3-test_shiftn.vhd -top testbench -access +rwc -gui
```

### Q6 (1840 ns)

```bash
xrun -v93 shiftn.vhd Q6-test_shiftn.vhd -top testbench -access +rwc -gui
```

---

## Folder Contents

- [shiftn.vhd](shiftn.vhd): configurable shift-register design.
- [Q3-test_shiftn.vhd](Q3-test_shiftn.vhd): shift-register testbench.
- [Q6-test_shiftn.vhd](Q6-test_shiftn.vhd): extended timing testbench.
