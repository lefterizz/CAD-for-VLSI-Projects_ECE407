# Lab 5 – Digital Circuit Testing

## Files

| Testbench | VHDL circuit files |
| --- | --- |
| [Exhaustive inputs](test_c17_all.vhd) | [c17.vhd](c17.vhd) |
| [Fault-free ATPG patterns](test_c17_atpg_free.vhd) | [c17.vhd](c17.vhd) |
| [N1 stuck-at-1](test_c17_atpg_n1_sa1.vhd) | [c17_n1_sa1.vhd](c17_n1_sa1.vhd) |
| [Parallel simulation](test_c17_parallel.vhd) | [c17.vhd](c17.vhd), [c17_n1_sa1.vhd](c17_n1_sa1.vhd), [c17_n7_sa0.vhd](c17_n7_sa0.vhd), [c17_g10_sa1.vhd](c17_g10_sa1.vhd) |

## Simulation

Compile the listed circuit files before the matching testbench in a VHDL simulator such as Cadence Xcelium. Run the first three benches separately because they share the `test_c17` entity name. The parallel bench uses `test_c17_parallel`. The VHDL needed for simulation is included; the simulator and generated outputs are not.
