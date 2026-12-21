# Lab 4 – Timing and Area in Logic Synthesis

## Overview

The included Part A scripts set up a constrained synthesis run for [the c17 benchmark](../lab4_material/c17.vhd) to compare timing and area without modifying the source circuit.

## Run

Start Cadence Genus from this folder. Source [init_lab4_PART_A.tcl](init_lab4_PART_A.tcl) to load and constrain the design, then [syn_report.tcl](syn_report.tcl) to synthesize and map it.

## Not Included

You need licensed Cadence Genus and an authorized copy of `osu018_stdcells.lib`. See [the root README](../README.md#external-library-for-synthesis) for the expected path and the `read_lib` setting. Part B and generated outputs are not included.
