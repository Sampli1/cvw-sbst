# n-detect ATPG of one instruction ($MODE) on the whole fault list: every fault is
# targeted until $N patterns detect it, so that compress.py has a choice.
set top bitmanipalu__137949 ;# Gate-level instance of the module
set OUT $env(OUT)

read_netlist -library $env(LIB)
read_netlist $env(NETLIST)
run_build_model $top

source $env(CONSTRAINTS)   ;# functional constraints of the instruction
run_drc

set_faults -model stuck
add_faults {zbb.ZBB}
add_faults {zbc.ZBC}

# Options of the search, from the environment
set merge    [expr {[info exists env(MERGE)] ? $env(MERGE) : "high"}]
set_atpg -abort_limit 1000 -merge $merge
if {[info exists env(DECISION)]} { set_atpg -decision $env(DECISION) }
run_atpg -ndetects $env(N)

report_summaries > $OUT/summary.rpt
write_faults $OUT/faults.txt -all -replace
write_patterns $OUT/patterns.stil -format stil -replace
exit
