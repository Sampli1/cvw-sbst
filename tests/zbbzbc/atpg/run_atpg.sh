#!/usr/bin/env bash

set -euo pipefail

CURRENT=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)
SBST=$(cd "$CURRENT/../../.." && pwd)
CVW=${CVW:-$(cd "$SBST/.." && pwd)}
GATE=${GATE:-$CVW/gate/syn_polito_rv32ib}
NETLIST=${NETLIST:-$GATE/wallypipelinedcore.sv}
LIB=${LIB:-$GATE/techLib.v}
CONSTRAINTS=${CONSTRAINTS:-$CURRENT/constraints.tcl}
OUT=${OUT:-$SBST/build/atpg/zbbzbc}

mkdir -p "$OUT"
cd "$OUT"
NETLIST="$NETLIST" LIB="$LIB" OUT="$OUT" CONSTRAINTS="$CONSTRAINTS" \
    tmax -shell "$CURRENT/atpg.tcl" 2>&1 | tee "$OUT/atpg.log"
