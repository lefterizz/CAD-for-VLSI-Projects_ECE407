# Lab 4 – Timing and Area in Logic Synthesis

## Overview

The included Part A scripts set up a constrained synthesis run for the c17 benchmark. The aim is to compare mapped implementations by timing and area without modifying the source circuit.

## Files

- [init_lab4_PART_A.tcl](init_lab4_PART_A.tcl): loads the circuit and cell library, elaborates the design, and defines timing constraints.
- [syn_report.tcl](syn_report.tcl): runs generic synthesis and technology mapping, then generates analysis outputs.

## Tools and Inputs

In Cadence Genus, load the initialization script before the synthesis script. Both the benchmark RTL and the standard-cell library must be available separately; adjust the input paths before running. Only Part A scripts are included here.
