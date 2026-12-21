# Part 1 (read HDL and lib)

read_hdl -vhdl ../lab4_material/c17.vhd

read_lib $env(HOME)/ece407/lab3/tutorial2/genus_tut/osu_stdcells/lib/tsmc018/signalstorm/osu018_stdcells.lib
#read_lib $env(HOME)/ece407/genus_tut/osu_stdcells/lib/tsmc018/signalstorm/osu018_stdcells.lib

elaborate c17

# Part 2 (set delays)

# Get the five input ports of c17
set n1_port [vfind . -port N1]
set n2_port [vfind . -port N2]
set n3_port [vfind . -port N3]
set n6_port [vfind . -port N6]
set n7_port [vfind . -port N7]

# Combine all into one list
set clock_ports [concat $n1_port $n2_port $n3_port $n6_port $n7_port]

# Now define the clock
# Set the SDC time unit to ps so 100000 means 100 ns.
set_units -time ps
create_clock -period 100000 -name clk1 $clock_ports

# Apply external delay 

# (individual)
external_delay -output 200000 [vfind . -port N22]
external_delay -output 200000 [vfind . -port N23]

# (alternative)
# external_delay -output 200000 [concat [vfind . -port N22] [vfind . -port N23]]

