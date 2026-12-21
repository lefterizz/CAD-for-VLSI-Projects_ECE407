# Lab 3 – RTL Simulation and Logic Synthesis

## Files

- [test_Register8.vhd](test_Register8.vhd): register stimulus. The associated RTL is in [lab3_material](../lab3_material/).
- [script_gen.tcl](script_gen.tcl) and [script_map.tcl](script_map.tcl): generic synthesis and technology mapping for `Mult8`.
- [Low](script_gen_low.tcl), [medium](script_gen_medium.tcl), and [high](script_gen_high.tcl) effort variants.

## Run

For the register simulation, compile `DFFClr.vhd` before `Register8.vhd`, then compile and run `test_Register8` in a VHDL simulator. For synthesis, start Cadence Genus from this folder, run `script_gen.tcl` and then `script_map.tcl` in the same session, or use one effort variant.

## Not Included

Genus needs a licensed installation and `osu018_stdcells.lib`. The VHDL is included, but the library is not. See [the root README](../README.md#external-library-for-synthesis) for the expected path and how to point `read_lib` at an authorized copy.
