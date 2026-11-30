"""Check the congruence projection and rational-fraction spacing on small inputs."""
from fractions import Fraction
from itertools import combinations
from math import gcd, prod


def subsets(items):
    for size in range(len(items) + 1):
        yield from combinations(items, size)


def spacing():
    box = list({Fraction(r, t) for r in range(20, 41) for t in range(20, 41)
                if gcd(r, t) == 1})
    box.sort()
    comparisons = 0
    for g in range(1, 120):
        for k in range(g):
            active = [v for v in box if (v.numerator - k * v.denominator) % g == 0]
            for u, v in zip(active, active[1:]):
                determinant = v.numerator * u.denominator - u.numerator * v.denominator
                assert determinant >= g and determinant % g == 0
                comparisons += 1
    return comparisons


def projections():
    checks = 0
    factors = (7, 11, 13)
    for g0 in (1, 2, 4, 6, 8):
        d = g0 * prod(factors)
        for r, t in ((17, 19), (23, 17), (19, 29)):
            residue = r * pow(t, -1, d) % d
            for pinned in subsets(factors):
                g = g0 * prod(pinned)
                s = d // g
                for k in range(d):
                    after = (residue - k) % g == 0
                    mask = (r - k * t) % g == 0
                    assert after == mask
                    if mask:
                        assert ((residue - k) % d == 0) == ((residue - k) % s == 0)
                    checks += 1
    return checks


if __name__ == "__main__":
    print(f"{spacing()} adjacent determinant checks and {projections()} "
          "post-freezing activation checks")
