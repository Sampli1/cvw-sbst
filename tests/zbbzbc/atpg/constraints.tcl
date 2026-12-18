# Functional constraints on the inputs of the bit manipulation unit, sourced by atpg.tcl after

add_pi_constraints 0 W64        ;# RV32: no word instructions (W64, UW64 are RV64 only)
add_pi_constraints 0 UW64
add_pi_constraints 1 BMUActive  ;# A reaches the units only for bit manipulation instructions
