"""Exact rational certificate for the nineteen-row two-anchor exponent."""
from fractions import Fraction

x = Fraction(53, 1700)
exp_lower = 1 + x + x*x/2 + x**3/6
assert exp_lower > Fraction(1043, 1011)
s_upper = 1 + 2/(exp_lower - 1)
assert 16*s_upper < 1027
print("certified upper bound for 16 s_17", float(16*s_upper))
