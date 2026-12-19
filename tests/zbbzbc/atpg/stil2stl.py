#!/usr/bin/env python3
"""Patterns of the constrained ATPG (one STIL file per instruction) -> atpg.S.

For every pattern: load A (and B for R-type) with li, run the instruction of its
mode, add the result to the signature.

    python3 tests/zbbzbc/atpg/stil2stl.py build/atpg/zbbzbc
"""

import re
import sys
from pathlib import Path

CURRENT = Path(__file__).resolve().parent
INSTR_FILE = CURRENT / "zbbzbc_instr.txt"
OUTPUT = CURRENT / "atpg.S"
PROLOGUE = ['#include "sbst.inc"', "", "SBST_BEGIN", "    SBST_SIG_INIT"]
EPILOGUE = ["    ret", "SBST_END", ""]


# zbbzbc_instr.txt, one line per instruction in the order of the chain:
# mode    BSelect ZBBSelect Funct3 Funct7 Rs2E B
# (Rs2E "-" and B "rs2": R-type, left free)
INSTR = {words[0]: words[1:] for words in map(str.split, INSTR_FILE.read_text().splitlines())}


def read_stil(path):
    """One {input: bit} per pattern."""
    text = path.read_text()
    body = re.search(r'"_pi" = \'(.*?)\'', text, re.S).group(1)
    names = re.findall(r'"([^"]+)"', body)
    return [dict(zip(names, pi)) for pi in re.findall(r'"_pi"=([a-zA-Z0-9]+);', text)]


def word(pi, name):
    """Value of a 32-bit input, from its bits name[31] .. name[0]."""
    return int("".join(pi[f"{name}[{i}]"] for i in range(31, -1, -1)), 2)


def gen_pattern(mode, rtype, pi):
    """li of the operands, the instruction, its result into the signature."""
    lines = [f"    li     a1, 0x{word(pi, 'A'):08x}"]
    if rtype:
        lines.append(f"    li     a2, 0x{word(pi, 'B'):08x}")
        lines.append(f"    {mode:6s} a3, a1, a2")
    else:
        lines.append(f"    {mode:6s} a3, a1")
    lines.append("    SBST_SIG a3")
    return lines


def main(base):
    lines = list(PROLOGUE)
    for mode, fields in INSTR.items():
        rtype = fields[-1] == "rs2"  # B column "rs2": B comes from a register, else it is the immediate
        stil_file = base / mode / "patterns.stil"
        patterns = read_stil(stil_file)
        lines.append(f"\n    /* {mode}: {len(patterns)} patterns */")
        for pi in patterns:
            lines += gen_pattern(mode, rtype, pi)
    lines += EPILOGUE
    OUTPUT.write_text("\n".join(lines))


if __name__ == "__main__":
    main(Path(sys.argv[1] if len(sys.argv) > 1 else "build/atpg/zbbzbc"))
