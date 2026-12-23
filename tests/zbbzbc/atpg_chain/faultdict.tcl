# Fault dictionary of one instruction of the chain ($MODE): the faults that each of
# its patterns detects alone, one file per pattern, $BASE/dict/$MODE/<n>.txt, read by compress.py.
set top bitmanipalu__137949 ;# Gate-level instance of the module
set BASE $env(BASE)
set MODE $env(MODE)
set stil $BASE/$MODE/patterns.stil

read_netlist -library $env(LIB)
read_netlist $env(NETLIST)
run_build_model $top
run_drc   ;# no constraints: the STIL file brings those of its instruction
set_faults -model stuck
set_patterns -external $stil

set s [open $stil]
set count [regexp -all {"pattern [0-9]+"} [read $s]]
close $s

file mkdir $BASE/dict/$MODE
for {set n 0} {$n < $count} {incr n} {
  remove_faults -all   ;# every pattern starts from the whole list
  add_faults {zbb.ZBB}
  add_faults {zbc.ZBC}
  run_fault_sim -first_pattern $n -last_pattern $n
  write_faults $BASE/dict/$MODE/$n.txt -class DT -collapsed -replace
}
exit
