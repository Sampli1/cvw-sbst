#!/usr/bin/env python3
"""Pool of n-detect patterns, with their fault dictionary (run_atpg.sh) -> atpg_n_detect.S.

Selects a fast set of patterns that detects every fault of the pool: a greedy
choice, then many rounds that replace a random part of it. For every pattern kept:
load A (and B for R-type) with li, run the instruction of its mode, add the result
to the signature.

    N=20 bash tests/zbbzbc/atpg_n_detect/run_atpg.sh
    python3 tests/zbbzbc/atpg_n_detect/compress.py build/atpg/zbbzbc_n_detect_20
"""

import random
import re
import sys
from dataclasses import dataclass
from pathlib import Path

CURRENT = Path(__file__).resolve().parent
INSTR_FILE = CURRENT / "zbbzbc_instr.txt"
OUTPUT = CURRENT / "atpg_n_detect.S"
PROLOGUE = ['#include "sbst.inc"', "", "SBST_BEGIN", "    SBST_SIG_INIT"]
EPILOGUE = ["    ret", "SBST_END", ""]
SIG_INSTR = 4  # instructions of SBST_SIG
ROUNDS = 3000
REMOVED = 0.15  # part of the solution replaced in each round
SEED = 1  # same seed, same routine


# zbbzbc_instr.txt, one line per instruction, in the order of the routine:
# mode    BSelect ZBBSelect Funct3 Funct7 Rs2E B
# (Rs2E "-" and B "rs2": R-type, left free)
INSTR = {words[0]: words[1:] for words in map(str.split, INSTR_FILE.read_text().splitlines())}


@dataclass(eq=False)  # two patterns are never the same, even with equal values
class Pattern:
    mode: str
    a: int
    b: int | None  # None: I-type, B is the immediate
    faults: int  # detected alone, one bit per fault
    cost: int  # instructions in the routine
    real: bool  # the core can reproduce it, see comparison_is_real


def read_stil(path):
    """One {input: bit} per pattern."""
    text = path.read_text()
    body = re.search(r'"_pi" = \'(.*?)\'', text, re.S).group(1)
    names = re.findall(r'"([^"]+)"', body)
    return [dict(zip(names, pi)) for pi in re.findall(r'"_pi"=([a-zA-Z0-9]+);', text)]


def read_faults(path):
    """Faults of a TestMAX fault list, as (sa0 or sa1, pin)."""
    lines = [line.split() for line in path.read_text().splitlines()]
    return [(words[0], words[2]) for words in lines if len(words) == 3 and words[0] in ("sa0", "sa1")]


def word(pi, name):
    """Value of a 32-bit input, from its bits name[31] .. name[0]."""
    return int("".join(pi[f"{name}[{i}]"] for i in range(31, -1, -1)), 2)


def signed(value):
    return value - (1 << 32) if value >> 31 else value


def li_cost(value):
    """Instructions of li: 1 for addi (12-bit signed) or lui (low 12 bits zero), else 2."""
    return 1 if -2048 <= signed(value) < 2048 or value & 0xFFF == 0 else 2


def comparison_is_real(mode, pi):
    """LT and LTU are free inputs for the ATPG, but the core computes them from A and B:
    a min/max pattern with other values detects faults that the instruction does not."""
    if mode not in ("min", "minu", "max", "maxu"):
        return True
    a, b = word(pi, "A"), word(pi, "B")
    return int(pi["LT"]) == (signed(a) < signed(b)) and int(pi["LTU"]) == (a < b)


def read_pool(base):
    """Every pattern of the run, instruction by instruction."""
    pool = []
    # One bit per fault of the module: the full list is the same in the folder of every instruction.
    all_faults = read_faults(base / next(iter(INSTR)) / "faults.txt")
    fault_bit = {fault: bit for bit, fault in enumerate(all_faults)}
    for mode, fields in INSTR.items():
        for number, pi in enumerate(read_stil(base / mode / "patterns.stil")):
            a = word(pi, "A")
            b = word(pi, "B") if fields[-1] == "rs2" else None
            faults = 0
            for fault in read_faults(base / "dict" / mode / f"{number}.txt"):
                faults |= 1 << fault_bit[fault]
            cost = li_cost(a) + (li_cost(b) if b is not None else 0) + 1 + SIG_INSTR
            pool.append(Pattern(mode, a, b, faults, cost, comparison_is_real(mode, pi)))
    return pool


def detected(patterns):
    """Faults detected by at least one of the patterns."""
    faults = 0
    for p in patterns:
        faults |= p.faults
    return faults


def total_cost(patterns):
    return sum(p.cost for p in patterns)


def complete(chosen, pool, target):
    """Heart of the script: greedy heuristic for the weighted set cover problem.

    Looks for the cheapest set of patterns (cost: instructions in the routine) that detects
    every fault of target, starting from the patterns already chosen:
    1. add the pattern with the most missing faults per instruction, until none is missing;
    2. drop the patterns that the later ones made useless, the most expensive first.
    Every fault of target is detected, but a cheaper set may exist."""
    chosen = list(chosen)
    missing = target & ~detected(chosen)
    while missing:
        best = max(pool, key=lambda p: (p.faults & missing).bit_count() / p.cost)
        chosen.append(best)
        missing &= ~best.faults
    # Without p, is every fault still detected? Then p is useless.
    for p in sorted(chosen, key=lambda p: p.cost, reverse=True):
        others = [q for q in chosen if q is not p]  # all the chosen patterns except p
        if detected(others) == target:
            chosen = others
    return chosen


def in_pool_order(chosen, pool):
    """The chosen patterns in the order of the pool, not in the order of choice."""
    chosen = set(chosen)
    return [p for p in pool if p in chosen]


def improve(solution, pool, target):
    """Replace a random part of the solution, keep the result if it is not worse."""
    rng = random.Random(SEED)
    for _ in range(ROUNDS):
        removed = set(rng.sample(solution, max(1, int(len(solution) * REMOVED))))
        candidate = complete([p for p in solution if p not in removed], pool, target)
        if total_cost(candidate) <= total_cost(solution):
            solution = candidate
    return in_pool_order(solution, pool)


def gen_pattern(p):
    """li of the operands, the instruction, its result into the signature."""
    lines = [f"    li     a1, 0x{p.a:08x}"]
    if p.b is None:
        lines.append(f"    {p.mode:6s} a3, a1")
    else:
        lines.append(f"    li     a2, 0x{p.b:08x}")
        lines.append(f"    {p.mode:6s} a3, a1, a2")
    lines.append("    SBST_SIG a3")
    return lines


def write_routine(patterns):
    lines = list(PROLOGUE)
    for mode in INSTR:
        of_mode = [p for p in patterns if p.mode == mode]
        lines.append(f"\n    /* {mode}: {len(of_mode)} patterns */")
        for p in of_mode:
            lines += gen_pattern(p)
    lines += EPILOGUE
    OUTPUT.write_text("\n".join(lines))


def report(name, patterns):
    print(f"{name:9s} {len(patterns)} patterns, about {total_cost(patterns)} instructions, "
          f"{detected(patterns).bit_count()} collapsed faults", flush=True)


def main(base):
    # Data: every pattern of the run, with the faults it detects
    pool = read_pool(base)
    report("pool:", pool)

    # Filter: only the patterns that the core can reproduce
    pool = [p for p in pool if p.real]
    report("real:", pool)

    # Algorithm: greedy set cover of every fault of the pool, then random improvements
    target = detected(pool)
    greedy = complete([], pool, target)
    greedy = in_pool_order(greedy, pool)
    report("greedy:", greedy)
    selected = improve(greedy, pool, target)
    report("improved:", selected)

    write_routine(selected)


if __name__ == "__main__":
    main(Path(sys.argv[1] if len(sys.argv) > 1 else "build/atpg/zbbzbc_n_detect_20"))
