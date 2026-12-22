# Laboratory Exercise 1 – Combinational Logic in VHDL

## Exercise 1 – Two-bit comparator

The comparator treats `A` and `B` as unsigned values. For each of the 16 input pairs, exactly one of `less`, `equal` and `greater` should be high. The testbench changes the pair every 10 ns.

## Exercise 2 – One-hot encoder

The encoder returns the position of the only set bit, counting from zero on the right. For example, `00000100` gives `0010`. The testbench tries all eight valid positions followed by four invalid inputs. Both `00000000` and `00000011` give `1111`, which is outside the valid range of 0 to 7.

---

## Running

Start in `Lab_1/`. Launch each simulation separately. Add the signals to the waveform before running for the indicated time, then close Xcelium before starting another test.

### Comparator (160 ns)

```bash
xrun -v93 ex1.vhd ex1_test.vhd -top ex1_test -access +rwc -gui
```

### Encoder (120 ns)

```bash
xrun -v93 ex2.vhd ex2_test.vhd -top ex2_test -access +rwc -gui
```

---

## Folder Contents

| Design | Source | Testbench |
| --- | --- | --- |
| Comparator | [ex1.vhd](ex1.vhd) | [ex1_test.vhd](ex1_test.vhd) |
| Encoder | [ex2.vhd](ex2.vhd) | [ex2_test.vhd](ex2_test.vhd) |
