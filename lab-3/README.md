# Lab 3 – RTL Simulation and Logic Synthesis

## Overview

Simulation of a register and synthesis of an 8-bit multiplier. The Tcl scripts separate generic synthesis from technology mapping and allow comparisons across synthesis effort levels.

## Files

- [test_Register8.vhd](test_Register8.vhd): VHDL stimulus for the register.
- [script_gen.tcl](script_gen.tcl) and [script_map.tcl](script_map.tcl): generic synthesis and technology mapping.
- [Low](script_gen_low.tcl), [medium](script_gen_medium.tcl), and [high](script_gen_high.tcl) effort variants.

## Tools and Inputs

The testbench requires the course register RTL and its dependencies. The Tcl scripts target Cadence Genus and require the multiplier RTL and a compatible standard-cell library. Update the input paths for your environment. Start with generic synthesis before running the mapping script in the same session. Generated netlists and reports are not included.
