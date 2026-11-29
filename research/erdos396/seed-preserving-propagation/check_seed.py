"""Replay interval demands, sharp odd periods, and a binary period for Salofe's seed."""

from collections import Counter
from math import gcd, prod
from pathlib import Path
import runpy

source = (
    Path(__file__).resolve().parents[1] / "positive-shift-obstructions" / "verify.py"
)
seed_data = runpy.run_path(str(source))
c = seed_data["N"]
factors = seed_data["REFERENCE_FACTORS"]
demands = Counter()
for index, row in enumerate(factors):
    assert prod(p**a for p, a in row) == c - index
    demands.update(dict(row))

odd_modulus = 1
for prime, demand in sorted(demands.items()):
    power, successful = 1, 0
    while successful < demand:
        power *= prime
        assert power <= 2 * c
        successful += int(2 * (c % power) >= power)
    if prime == 2:
        assert power == 2**32
    else:
        odd_modulus *= power

assert len(demands) == 85 and demands[2] == 19
assert odd_modulus.bit_length() == 3810 and len(str(odd_modulus)) == 1147
blocks = 2**30 - 1
extra = blocks // gcd(blocks, odd_modulus)
assert extra == 10261
lower, upper = c % 16, (c // 16) % blocks
assert (lower.bit_count(), upper.bit_count()) == (2, 18)
modulus = 16 * extra * odd_modulus
assert modulus % 16 == 0 and modulus % blocks == 0
assert pow(2, 32) // (16 * extra) > 26000

width = len(factors)
small_part = prod(
    p ** seed_data["valuation"](c - width, p) for p in demands if p <= width
)
compatible = [j for j in range(width) if width - j == small_part]
assert small_part == 6 and compatible == [12]

print(
    "Old odd prime moduli", len(demands) - 1, "product bits", odd_modulus.bit_length()
)
print(
    "Binary demand",
    demands[2],
    "guaranteed binary weight",
    lower.bit_count() + upper.bit_count(),
)
print("Certified full modulus", 16 * extra, "times its mandatory odd part")
print("Compatible small-prime alignment offsets", compatible)
