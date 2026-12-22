# Laboratory Exercise 5 – Digital Circuit Testing

## Description

The exhaustive test applies all 32 input combinations to c17. The shorter test uses seven ATPG patterns. Each pattern lasts 10 ns.

## Fault Detection

The parallel testbench drives the reference circuit and three faulty copies with the same inputs. A pattern detects a fault when either output differs from the corresponding reference output.

For example, the third pattern sets `N1 N2 N3 N6 N7` to `00111`. In the reference circuit, `G10` is high and `N22` is low. With `N1` stuck at 1, `G10` goes low and `N22` goes high. Compare `N22` with `N22_N1_SA1` between 20 and 30 ns.

The first three testbenches share the entity name `test_c17`. Compile one at a time.

---

## Running

Start in `Lab_5/`. Launch each simulation separately. Add the signals to the waveform before running for the indicated time, then close Xcelium before starting another test.

### Exhaustive test (320 ns)

```bash
xrun -v93 c17.vhd test_c17_all.vhd -top test_c17 -access +rwc -gui
```

### Fault-free ATPG test (70 ns)

```bash
xrun -v93 c17.vhd test_c17_atpg_free.vhd -top test_c17 -access +rwc -gui
```

### N1 stuck at 1 (70 ns)

```bash
xrun -v93 c17_n1_sa1.vhd test_c17_atpg_n1_sa1.vhd -top test_c17 -access +rwc -gui
```

### Parallel fault simulation (70 ns)

```bash
xrun -v93 c17.vhd c17_n1_sa1.vhd c17_n7_sa0.vhd c17_g10_sa1.vhd test_c17_parallel.vhd -top test_c17_parallel -access +rwc -gui
```

---

## Folder Contents

| Testbench | VHDL circuit files |
| --- | --- |
| [Exhaustive inputs](test_c17_all.vhd) | [c17.vhd](c17.vhd) |
| [Fault-free ATPG patterns](test_c17_atpg_free.vhd) | [c17.vhd](c17.vhd) |
| [N1 stuck-at-1](test_c17_atpg_n1_sa1.vhd) | [c17_n1_sa1.vhd](c17_n1_sa1.vhd) |
| [Parallel simulation](test_c17_parallel.vhd) | [c17.vhd](c17.vhd), [c17_n1_sa1.vhd](c17_n1_sa1.vhd), [c17_n7_sa0.vhd](c17_n7_sa0.vhd), [c17_g10_sa1.vhd](c17_g10_sa1.vhd) |
