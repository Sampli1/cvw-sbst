#!/usr/bin/env bash
# n-detect ATPG of every instruction, then the fault dictionary of its patterns:
#     N=20 bash run_atpg.sh
#     N=20 MERGE=off DECISION=random bash run_atpg.sh   (a more varied pool)

set -euo pipefail

CURRENT=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)
SBST=$(cd "$CURRENT/../../.." && pwd)
CVW=${CVW:-$(cd "$SBST/.." && pwd)}
GATE=${GATE:-$CVW/gate/syn_polito_rv32ib}
NETLIST=${NETLIST:-$GATE/wallypipelinedcore.sv}
LIB=${LIB:-$GATE/techLib.v}
CONSTRAINTS=$CURRENT/constraints.tcl
N=${N:-20}
BASE=${OUT:-$SBST/build/atpg/zbbzbc_n_detect_$N}
mkdir -p "$BASE" && BASE=$(cd "$BASE" && pwd)   # absolute: tmax runs inside the folder of each instruction
export NETLIST LIB CONSTRAINTS BASE N   # read by the Tcl scripts, like MERGE and DECISION if set
MODES=$(cut -d' ' -f1 "$CURRENT/zbbzbc_instr.txt")

# No chain: every instruction starts from the whole fault list, the selection handles the overlaps.
# stdin closed: after an error tmax exits instead of waiting at its prompt.
for mode in $MODES; do
    out="$BASE/$mode"
    mkdir -p "$out"
    rm -f "$out/patterns.stil"
    cd "$out"
    OUT="$out" MODE="$mode" tmax -shell "$CURRENT/atpg.tcl" </dev/null 2>&1 | tee "$out/atpg.log"
    [ -s "$out/patterns.stil" ] || { echo "$mode: no patterns.stil, see $out/atpg.log" >&2; exit 1; }
done

# Dictionary: one session per instruction, the STIL file of each one brings its own constraints.
for mode in $MODES; do
    out="$BASE/$mode"
    grep -q '"pattern ' "$out/patterns.stil" || continue   # no patterns (maxu)
    cd "$out"
    MODE="$mode" tmax -shell "$CURRENT/faultdict.tcl" </dev/null 2>&1 | tee "$out/faultdict.log"
done
