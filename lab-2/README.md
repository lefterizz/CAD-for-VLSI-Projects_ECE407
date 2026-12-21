# Lab 2 – Shift Register Simulation

## Overview

Two VHDL testbenches drive a configurable shift register. They exercise loading and shifting test patterns while exposing control and output changes in simulation.

## Files

- [Q3-test_shiftn.vhd](Q3-test_shiftn.vhd): first shift-register testbench.
- [Q6-test_shiftn.vhd](Q6-test_shiftn.vhd): extended timing testbench with additional input patterns.

## Simulation

Compile the course-provided `ShiftN` design before the testbench. Run each bench separately, since both define `testbench`. Inspect the clock, clear, load, shift, direction, and output signals. The design file and waveforms are not included.
