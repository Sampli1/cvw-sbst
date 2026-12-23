#!/usr/bin/env bash
# Chain of constrained ATPG runs, then the fault dictionary of its patterns: bash run_atpg.sh

set -euo pipefail

CURRENT=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)
SBST=$(cd "$CURRENT/../../.." && pwd)
CVW=${CVW:-$(cd "$SBST/.." && pwd)}
GATE=${GATE:-$CVW/gate/syn_polito_rv32ib}
NETLIST=${NETLIST:-$GATE/wallypipelinedcore.sv}
LIB=${LIB:-$GATE/techLib.v}
CONSTRAINTS=$CURRENT/constraints.tcl
BASE=${OUT:-$SBST/build/atpg/zbbzbc_chain}
mkdir -p "$BASE" && BASE=$(cd "$BASE" && pwd)   # absolute: tmax runs inside the folder of each instruction
export NETLIST LIB CONSTRAINTS BASE   # read by the Tcl scripts
MODES=$(cut -d' ' -f1 "$CURRENT/zbbzbc_instr.txt")

# One run per instruction, in the order of zbbzbc_instr.txt: each one starts from the faults
# that the earlier ones left. stdin closed: after an error tmax exits instead of waiting.
prev=""
for mode in $MODES; do
    out="$BASE/$mode"
    mkdir -p "$out"
    rm -f "$out/patterns.stil"
    cd "$out"
    env OUT="$out" MODE="$mode" ${prev:+PREV="$prev"} \
        tmax -shell "$CURRENT/atpg.tcl" </dev/null 2>&1 | tee "$out/atpg.log"
    [ -s "$out/patterns.stil" ] || { echo "$mode: no patterns.stil, see $out/atpg.log" >&2; exit 1; }
    # Next run: keep the detected faults (DS, DI; -- are equivalents), every other class back to NC.
    awk '$1 ~ /^sa[01]$/ && $2 != "DS" && $2 != "DI" && $2 != "--" { $2 = "NC" } { print }' \
        "$out/faults.txt" >"$out/faults_next.txt"
    prev="$out/faults_next.txt"
done

# Dictionary: one session per instruction, the STIL file of each one brings its own constraints.
for mode in $MODES; do
    out="$BASE/$mode"
    grep -q '"pattern ' "$out/patterns.stil" || continue   # no patterns (maxu)
    cd "$out"
    MODE="$mode" tmax -shell "$CURRENT/faultdict.tcl" </dev/null 2>&1 | tee "$out/faultdict.log"
done
