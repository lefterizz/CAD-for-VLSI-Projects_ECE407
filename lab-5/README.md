# Lab 5 – Digital Circuit Testing

## Overview

VHDL testbenches for the c17 combinational benchmark compare exhaustive input stimulus with selected ATPG patterns and exercise stuck-at fault models.

## Files

- [test_c17_all.vhd](test_c17_all.vhd): exhaustive input stimulus.
- [test_c17_atpg_free.vhd](test_c17_atpg_free.vhd): ATPG patterns for the fault-free circuit.
- [test_c17_atpg_n1_sa1.vhd](test_c17_atpg_n1_sa1.vhd): stimulus for an N1 stuck-at-1 fault model.
- [test_c17_parallel.vhd](test_c17_parallel.vhd): parallel circuit simulation.

## Simulation

Compile the matching benchmark design or fault model before the testbench in a VHDL simulator. Simulate the benches separately where they share the `test_c17` entity name. Circuit variants and generated outputs are not included.
