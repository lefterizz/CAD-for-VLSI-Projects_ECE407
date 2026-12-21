# ECE407 – CAD for VLSI

## Overview

VHDL design, simulation, and logic synthesis coursework from the University of Cyprus, Fall 2026. This repository contains selected source files and testbenches, not the written lab reports.

## Coding Exercises

| Folder | Implementation |
| --- | --- |
| [Lab 1](lab-1/) | Two-bit comparator and one-hot encoder, each with a VHDL testbench. |
| [Lab 2](lab-2/) | Shift-register testbenches for loading, clearing, and shifting, including the timing exercise. |
| [Lab 3](lab-3/) | Register testbench and Cadence Genus Tcl scripts for generic synthesis, technology mapping, and synthesis-effort comparisons. |
| [Lab 4](lab-4/) | Tcl scripts for the Part A c17 synthesis and timing/area comparison. |
| [Lab 5](lab-5/) | VHDL testbenches for exhaustive c17 testing, ATPG patterns, and fault-model simulation. |

## Run Requirements

For Lab 1, compile each design with its matching testbench in a VHDL simulator such as Cadence Xcelium. Later testbenches require their corresponding course-supplied designs. Compile the two Lab 2 testbenches separately because both declare the same testbench entity. The synthesis scripts target Cadence Genus and require the lab circuit files and cell libraries; check the relative paths before running.

## Repository Structure

One folder per lab. Reports, submission archives, assignment sheets, generated outputs, and course-provided design files and tool libraries are not included.
