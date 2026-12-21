##tcl file adapted from http://ece.colorado.edu/~ecen5007/cadence/

## This tells the compiler where to look for the libraries (choose one option).

#option a: load library with relative path (must have the osu_stdcells in the working directory) 
read_lib $env(HOME)/ece407/lab3/tutorial2/genus_tut/osu_stdcells/lib/tsmc018/signalstorm/osu018_stdcells.lib

#option b: load library with absolute path (must always have the osu_stdcells in the referenced path)
#read_lib $env(HOME)/ece407/genus_tut/osu_stdcells/lib/tsmc018/signalstorm/osu018_stdcells.lib


## This must point to your VHDL/verilog file
## it is recommended that you put your VHDL/verilog in a folder called rtl_code in
## the directory that you are running genus out of.

## CHANGE THESE LINES to your VHDL/verilog file names, 
## if you follow the tutorial you do not need to change anything

read_hdl -vhdl ../lab3_material/Full_Adder.vhd
read_hdl -vhdl ../lab3_material/Adder8.vhd
read_hdl -vhdl ../lab3_material/AllZero.vhd
read_hdl -vhdl ../lab3_material/Mux8.vhd
read_hdl -vhdl ../lab3_material/DFFClr.vhd
read_hdl -vhdl ../lab3_material/Register8.vhd
read_hdl -vhdl ../lab3_material/ShiftN.vhd
read_hdl -vhdl ../lab3_material/SM_1.vhd
read_hdl -vhdl ../lab3_material/Mult8.vhd

## This buils the general block
elaborate

## This allows you to define a clock and the maximum allowable delays
## You will use it these in the next tutorial
## READ MORE ABOUT THIS SO THAT YOU CAN PROPERLY CREATE A TIMING FILE
#set clock [define_clock -period 300 -name clk]
#external delay -input 300 -edge rise clk
#external delay -output 2000 -edge rise p1

## This synthesizes your code to generic technology
set_db syn_generic_effort medium
syn_generic
#syn_generic -effort ultra

## This synthesizes your code to a specific technology (must run generic first)
#syn_map

## This writes all your files
write_hdl -generic > Mult8_gen.v

## This create all the important reports
report_timing -unconstrained > report_timing_medium.rpt
report_area > report_area_medium.rpt
report_power > report_power_medium.rpt
report_gates > report_gates_medium.rpt
report_nets > report_nets_medium.rpt

