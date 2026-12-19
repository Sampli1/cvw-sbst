set top bitmanipalu__137949 ;# Gate-level instance of the module
set OUT $env(OUT)
file mkdir $OUT

read_netlist -library $env(LIB)
read_netlist $env(NETLIST)
run_build_model $top

# Functional constraints of the instruction $env(MODE)
source $env(CONSTRAINTS)
run_drc

set_faults -model stuck
if {[info exists env(PREV)]} {
  read_faults $env(PREV) -retain_code   ;# faults detected by the earlier runs stay DT, the rest is targeted
} else {
  add_faults {zbb.ZBB}
  add_faults {zbc.ZBC}
}

set_atpg -abort_limit 1000
run_atpg
report_summaries > $OUT/summary.rpt
report_faults -level {5 10} > $OUT/by_block.rpt
write_faults $OUT/faults.txt -all -replace
write_patterns $OUT/patterns.stil -format stil -replace
exit
