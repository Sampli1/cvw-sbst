set top bitmanipalu__137949 ;# Gate-level instance of the module
set OUT $env(OUT)
file mkdir $OUT

read_netlist -library $env(LIB)
read_netlist $env(NETLIST)
run_build_model $top

# Functional constraints
source $env(CONSTRAINTS)
run_drc

set_faults -model stuck
add_faults {zbb.ZBB}
add_faults {zbc.ZBC}

run_atpg
report_summaries > $OUT/summary.rpt
report_faults -level {5 10} > $OUT/by_block.rpt
write_faults $OUT/faults.txt -all -replace
write_patterns $OUT/patterns.stil -format stil -replace
exit
