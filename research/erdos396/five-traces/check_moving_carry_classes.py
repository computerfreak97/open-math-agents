"""Replay critical-fiber counts, translated resultants and the stable-cut test."""
from math import gcd

from sympy import Poly, primerange, symbols
from check_moving_dickson import trace_lucas


def second_kind(degree, x):
    previous, current = Poly(0, x), Poly(1, x)
    for _ in range(1, degree):
        previous, current = current, Poly(x, x) * current - previous
    return current


def valuation(value, prime):
    count = 0
    while value % prime == 0:
        count += 1
        value //= prime
    return count


def carries(left, right, prime):
    total, incoming = 0, 0
    while left or right or incoming:
        incoming = (left % prime + right % prime + incoming) // prime
        left //= prime
        right //= prime
        total += incoming
    return total


def stable_cuts(center, prime, limit, radius):
    count, level = 0, prime
    while level <= limit:
        residue = center % level
        count += level + 2*radius <= 2*residue and residue < level-radius
        level *= prime
    return count


def run():
    primes = list(primerange(5, 300))
    x = symbols("x")
    count_fiber = count_resultant = count_low = count_box = 0
    for a, ell in [(1, 7), (1, 11), (7, 11), (7, 13)]:
        m = a * ell
        u = second_kind(m, x)
        # For these degrees only three distinct differences suffice for this replay.
        resultants = {k: abs(int(u.resultant(u.shift(k)))) for k in (1, 2, 3)}
        assert all(resultants.values())
        for p in primes:
            if m % p == 0:
                continue
            data = [trace_lucas(t, m, p) for t in range(p)]
            critical = {t for t, (output, slope) in enumerate(data) if slope == 0}
            assert all(data[t][0] in (2, p-2) for t in critical)
            assert len(critical) == gcd(m, p-1) + gcd(m, p+1) - 2
            count_fiber += 1
            for k, resultant in resultants.items():
                overlap = sum((t+k) % p in critical for t in critical)
                assert overlap <= valuation(resultant, p)
                count_resultant += 1
            if gcd(ell, p*p-1) == 1:
                base = [trace_lucas(t, a, p) for t in range(p)]
                assert critical == {t for t, (_, slope) in enumerate(base) if slope == 0}
                assert sorted(y for y, _ in data) == sorted(y for y, _ in base)
                count_low += 1
    for center in (123, 1376, 8551, 16583):
        for p in (2, 3, 5, 7, 13):
            for radius in (0, 1, 6, 15):
                guarantee = stable_cuts(center, p, 152, radius)
                for dx in range(-radius, radius+1):
                    for dy in range(-radius, radius+1):
                        assert guarantee <= carries(center+dx, center+dy, p)
                        count_box += 1
    print(f"{count_fiber} exact critical counts, {count_resultant} resultant bounds, "
          f"{count_low} permutation-fiber comparisons, {count_box} shifted carry checks")


if __name__ == "__main__":
    run()
