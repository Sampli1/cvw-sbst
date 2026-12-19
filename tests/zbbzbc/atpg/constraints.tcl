# Functional constraints on the inputs of the bit manipulation unit sourced by atpg.tcl


# zbbzbc_instr.txt, next to this file, one line per instruction in the order of the chain:
# mode    BSelect ZBBSelect Funct3 Funct7 Rs2E B
# (Rs2E "-" and B "rs2": R-type, left free)
set f [open [file join [file dirname [info script]] zbbzbc_instr.txt]]
foreach line [split [string trim [read $f]] "\n"] {
  set MODE_TABLE([lindex $line 0]) [lrange $line 1 end]
}
close $f

# Constrain each bit of a bus to the bits of a value.
proc add_pi_constraints_bus {bus width value} {
  for {set i 0} {$i < $width} {incr i} {
    add_pi_constraints [expr {($value >> $i) & 1}] "$bus\[$i\]"
  }
}

set mode $env(MODE)

if {$mode eq "free"} { return }   ;# unconstrained

lassign $MODE_TABLE($mode) bsel zsel f3 f7 rs2 b

add_pi_constraints 1 BMUActive    ;# a bit manipulation instruction is in E
add_pi_constraints_bus BSelect     4 $bsel
add_pi_constraints_bus ZBBSelect   4 $zsel
add_pi_constraints_bus BALUControl 3 0               ;# no rotate, mask or preshift
add_pi_constraints_bus Funct3      3 $f3
add_pi_constraints_bus Funct7      7 $f7
if {$rs2 ne "-"} { add_pi_constraints_bus Rs2E 5 $rs2 }   ;# I-type: rs2 field of the encoding; R-type: register number, free
if {$b ne "rs2"} { add_pi_constraints_bus B 32 $b }       ;# I-type: B is the immediate; R-type: rs2 value, free

