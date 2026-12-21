# Lab 1 – Combinational Logic in VHDL

## Overview

Two combinational designs: a two-bit unsigned comparator and an encoder for inputs with exactly one bit set to 1.

## Files

| Design | Source | Testbench |
| --- | --- | --- |
| Comparator | [ex1.vhd](ex1.vhd) | [ex1_test.vhd](ex1_test.vhd) |
| Encoder | [ex2.vhd](ex2.vhd) | [ex2_test.vhd](ex2_test.vhd) |

## Simulation

Compile each design before its matching testbench in a VHDL simulator such as Cadence Xcelium. Run `ex1_test` to inspect less-than, equal, and greater-than across the input pairs. Run `ex2_test` to inspect the encoded position for each one-hot input and the selected invalid inputs.
