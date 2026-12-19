# Functional constraints on the inputs of the bit manipulation unit sourced by atpg.tcl


set MODES {clmul clmulh clmulr cpop clz ctz min minu max maxu orc.b rev8 sext.b sext.h zext.h}

# mode    BSelect ZBBSelect Funct3 Funct7 Rs2E B (immediate, or rs2: free)
array set MODE_TABLE {
  clmul   {0x3 0x0 0x1 0x05 -  rs2}
  clmulh  {0x3 0x0 0x3 0x05 -  rs2}
  clmulr  {0x3 0x1 0x2 0x05 -  rs2}
  clz     {0x2 0x0 0x1 0x30 0  0x600}
  ctz     {0x2 0x0 0x1 0x30 1  0x601}
  cpop    {0x2 0x0 0x1 0x30 2  0x602}
  sext.b  {0x2 0x1 0x1 0x30 4  0x604}
  sext.h  {0x2 0x1 0x1 0x30 5  0x605}
  zext.h  {0x2 0x1 0x4 0x04 0  0x080}
  orc.b   {0x2 0x2 0x5 0x14 7  0x287}
  rev8    {0x2 0x2 0x5 0x34 24 0x698}
  min     {0x2 0x3 0x4 0x05 -  rs2}
  minu    {0x2 0x3 0x5 0x05 -  rs2}
  max     {0x2 0x7 0x6 0x05 -  rs2}
  maxu    {0x2 0x7 0x7 0x05 -  rs2}
}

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

