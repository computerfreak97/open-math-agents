"""Integrate the lagged centered upper-half functions on exact rational grids."""
from fractions import Fraction
from math import gcd, lcm


def covariance(a, b):
    # Both square waves are constant in each grid cell.
    cells = 2*lcm(a, b)
    total = 0
    for k in range(cells):
        left = 1 if ((2*k+1)*a) % (2*cells) >= cells else -1
        right = 1 if ((2*k+1)*b) % (2*cells) >= cells else -1
        total += left*right
    return Fraction(total, 4*cells)


def formula(a, b):
    common = gcd(a, b)
    if (a//common) % 2 == 0 or (b//common) % 2 == 0:
        return Fraction()
    return Fraction(common*common, 4*a*b)


pairs = {(a,b) for a in range(1,33) for b in range(1,33)}
for prime in (2,3,5,7):
    for u in range(1,10):
        for v in range(1,10):
            if u % prime and v % prime:
                for lag in range(3):
                    pairs.add((u*prime**lag,v))
for a,b in sorted(pairs):
    assert covariance(a,b) == formula(a,b), (a,b)
print(f'{len(pairs)} exact square-wave pairs including lags 0, 1, 2 at bases 2, 3, 5, 7')
