# ECE407 – CAD for VLSI

## Overview

VHDL design, simulation, and logic synthesis coursework from the University of Cyprus, Fall 2026. Each lab links its source and explains its run requirements.

| Lab | Included in the repo | Needed separately |
| --- | --- | --- |
| [Lab 1](lab-1/) | Comparator and encoder designs and testbenches. | A VHDL simulator such as Cadence Xcelium. |
| [Lab 2](lab-2/) | Shift-register design and both testbenches. | A VHDL simulator. Run the benches separately. |
| [Lab 3](lab-3/) | VHDL source in [lab3_material](lab3_material/) and testbench and synthesis scripts in the lab folder. | A VHDL simulator for the register test; Cadence Genus and the external cell library for synthesis. |
| [Lab 4](lab-4/) | [c17 benchmark VHDL](lab4_material/c17.vhd) and Part A synthesis scripts. | Cadence Genus and the external cell library. Part B is not included. |
| [Lab 5](lab-5/) | c17 design, fault variants, and testbenches. | A VHDL simulator. Compile the matching circuit before running each bench. |

## External Library for Synthesis

The Lab 3 and Lab 4 Tcl scripts require `osu018_stdcells.lib`. It is not redistributed here. Obtain it from an authorized course or tool installation. Either place it at `$HOME/ece407/lab3/tutorial2/genus_tut/osu_stdcells/lib/tsmc018/signalstorm/osu018_stdcells.lib` or point each script’s `read_lib` command at your authorized local copy. Start Genus from the lab’s own folder so the relative VHDL paths resolve. Cadence tools and licenses are also not included.

Reports, handouts, submission archives, and generated outputs are not included.

## Why the Lab 3 and Lab 4 material folders are at the root

`lab3_material/` and `lab4_material/` contain the VHDL sources for Labs 3 and 4, respectively. They sit beside `lab-3/` and `lab-4/` because the original Genus scripts load VHDL using `../lab3_material/` and `../lab4_material/`. Start Genus from the corresponding lab folder and leave the material directories at the repository root so those paths resolve unchanged.
