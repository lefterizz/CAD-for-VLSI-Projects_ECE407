#Part 3 (synthesis)

# Exclusion command
set_db [get_db lib_cells || grep *OAI21X1*] .avoid true

# Remove the exclusion
#set_db [get_db lib_cells || grep *OAI21X1*] .avoid false

# Enforcing of the specific cell (tutorial example, not used in this run)
#set_db [get_db lib_cells || grep *OAI21X1*] .preserve false
#set_db [get_db lib_cells || grep *OAI21X1*] .avoid false


# Synthesize to mapped technology
syn_generic
#syn_generic -effort high  ;# Tutorial syntax; active effort setting is above when used.
syn_map

# Write the mapped implementation
write_hdl -mapped > c17_PART_A_synth_map.v

# Report
#report_area > report_area.rpt
#report_nets > report_nets.rpt
#report_timing -unconstrained > report_timing.rpt
#report_gates > report_gates.rpt
#report_power > report_power.rpt

# Report 2 (reports for this run)
report_area > report_area.rpt
report_nets > report_nets.rpt
report_timing -unconstrained > report_time.rpt
report_gates > report_gates.rpt
report_power > report_power.rpt


