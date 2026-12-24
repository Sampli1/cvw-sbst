# Generates 8 random 32-bit seeds with a balanced number of 0s and 1s
import random

rng = random.Random(1)
seeds = []
while len(seeds) < 8:
  s = rng.getrandbits(32)
  if 14 <= bin(s).count("1") <= 18:
    seeds.append(s)

for s in seeds:
  print("0x%08x | %d ones" % (s, bin(s).count("1")))


# results
# 0x2265b1f5 16 ones
# 0x91b7584a 15 ones
# 0xcd613e30 15 ones
# 0xc386bbc4 16 ones
# 0x1e2feb89 18 ones
# 0xc2ce6f44 16 ones
# 0x7311d8a3 15 ones
# 0xa6cecc1b 17 ones