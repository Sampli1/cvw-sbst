#!/usr/bin/env bash

set -euo pipefail

CURRENT=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)
SBST=$(cd "$CURRENT/../../.." && pwd)
CVW=${CVW:-$(cd "$SBST/.." && pwd)}
GATE=${GATE:-$CVW/gate/syn_polito_rv32ib}
NETLIST=${NETLIST:-$GATE/wallypipelinedcore.sv}
LIB=${LIB:-$GATE/techLib.v}
CONSTRAINTS=${CONSTRAINTS:-$CURRENT/constraints.tcl}
BASE=${OUT:-$SBST/build/atpg/zbbzbc}

# Instructions in the order of MODES in constraints.tcl, or a subset: MODES="clz cpop" bash run_atpg.sh
# Unconstrained run, outside the chain: MODES=free bash run_atpg.sh
MODES=${MODES:-$(sed -n 's/^set MODES {\(.*\)}/\1/p' "$CONSTRAINTS")}

prev=""
for mode in $MODES; do
    out="$BASE/$mode"
    mkdir -p "$out"
    cd "$out"
    env NETLIST="$NETLIST" LIB="$LIB" OUT="$out" CONSTRAINTS="$CONSTRAINTS" MODE="$mode" \
        ${prev:+PREV="$prev"} tmax -shell "$CURRENT/atpg.tcl" 2>&1 | tee "$out/atpg.log"
    # Next run: keep the detected faults (DS, DI; -- are equivalents), every other class back to NC.
    awk '$1 ~ /^sa[01]$/ && $2 != "DS" && $2 != "DI" && $2 != "--" { $2 = "NC" } { print }' \
        "$out/faults.txt" >"$out/faults_next.txt"
    prev="$out/faults_next.txt"
done

# Faults detected by the whole chain: the list of the last run.
[ "$MODES" = free ] || cp "$out/faults.txt" "$BASE/faults.txt"
