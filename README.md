# ECE 407 – CAD for VLSI

This repository contains the laboratory exercises I completed for **ECE 407 – CAD for VLSI** at the University of Cyprus in Fall 2026.

The first two labs use VHDL testbenches to check combinational and sequential circuits. The next two use Cadence Genus to synthesise a multiplier and map a small circuit to standard cells. The final lab uses that same circuit to show how a fault inside a gate network can change an output.

---

## Course Overview

The labs follow a digital design from its VHDL description through simulation, logic synthesis and testing. Two designs connect the exercises. Lab 3 uses shift registers and an adder to implement multiplication. Labs 4 and 5 use the six NAND gates of the c17 benchmark to study timing and fault detection.

## Topics Covered

- Combinational logic and exhaustive input testing
- Clocked processes, asynchronous clear and propagation delays
- Structural VHDL and register-transfer level (RTL) simulation
- Generic synthesis, technology mapping and synthesis effort
- Timing constraints, cell selection and area reports
- Stuck-at faults and automatic test pattern generation (ATPG)

---

## Laboratory Exercises

| Lab | Design | What to look for |
| --- | --- | --- |
| [Lab 1](Lab_1/) | Comparator and one-hot encoder | How the encoder handles invalid inputs |
| [Lab 2](Lab_2/) | Bidirectional shift register | When the output changes after a clear, load or shift |
| [Lab 3](Lab_3/) | Register and shift-and-add multiplier | How generic logic maps to library cells |
| [Lab 4](Lab_4/) | c17 benchmark, Part A | How the mapping constraints affect cell selection |
| [Lab 5](Lab_5/) | c17 and three faulty circuits | Which input patterns expose each fault |

## Repository Structure

Each lab has its own README with implementation notes and commands. The synthesis scripts read their VHDL inputs from the local `material/` folder.

```text
Lab_1/    Comparator, encoder and their testbenches
Lab_2/    Shift register and two testbenches
Lab_3/    Register testbench and multiplier synthesis scripts
  material/    Multiplier and component sources
Lab_4/    Initialisation and synthesis scripts
  material/    c17 source
Lab_5/    Reference circuit, fault models and four testbenches
```

---

## Building and Running

Run commands from the corresponding lab folder. For example, to simulate the comparator with Cadence Xcelium, start at the repository root and run

```bash
cd Lab_1
xrun -v93 ex1.vhd ex1_test.vhd -top ex1_test -access +rwc -gui
```

In SimVision, add `A`, `B`, `less`, `equal` and `greater` to the waveform and run for 160 ns to see all 16 input pairs.

### External Library for Synthesis

Labs 3 and 4 require Cadence Genus and the OSU 0.18 µm cell library. The active `read_lib` commands expect

```text
$HOME/ece407/lab3/tutorial2/genus_tut/osu_stdcells/lib/tsmc018/signalstorm/osu018_stdcells.lib
```

If your authorised copy is elsewhere, update the active `read_lib` line in each script you use.

## Notes

This is an academic archive for educational use. It includes course-supplied designs alongside my lab work. Lab 4 covers Part A only. Course handouts, submission archives, generated reports, waveforms, Cadence tools and the cell library are excluded.
