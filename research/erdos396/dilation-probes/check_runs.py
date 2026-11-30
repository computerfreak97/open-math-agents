"""Exact phase-cell checks for the consecutive and compound dilation formulas."""
from collections import defaultdict
from fractions import Fraction
from functools import reduce
from itertools import combinations_with_replacement
from math import comb, factorial, gcd, lcm


def low_distribution(multipliers):
    cuts = {Fraction(0), Fraction(1)}
    for d in multipliers:
        cuts.update(Fraction(j, 2*d) for j in range(1, 2*d))
    ordered = sorted(cuts)
    mass = defaultdict(Fraction)
    for left, right in zip(ordered, ordered[1:]):
        midpoint = (left + right)/2
        bits = tuple(int((2*d*midpoint).__floor__() % 2 == 0) for d in multipliers)
        mass[bits] += right - left
    assert sum(mass.values()) == 1
    return mass


def exact_joint_lower(a, b):
    grid = 2*lcm(a, b)
    both = sum((2*a*(2*k+1)//(2*grid)) % 2 == 0 and
               (2*b*(2*k+1)//(2*grid)) % 2 == 0 for k in range(grid))
    return Fraction(both, grid)


def minimum_supply(dilation_limit, positions, demand):
    cells = low_distribution(tuple(range(1, dilation_limit+1)))
    # Upper and lower have the same joint distribution by reflection.
    items = list(cells.items())
    total = Fraction(0)
    for sample in combinations_with_replacement(range(len(items)), positions):
        bits = [items[i][0] for i in sample]
        if any(sum(column)<demand for column in zip(*bits)):
            continue
        contribution = Fraction(factorial(positions))
        for i in set(sample):
            count = sample.count(i)
            contribution *= items[i][1]**count / factorial(count)
        total += contribution
    return total


def all_ones(multipliers):
    mult = tuple(sorted(set(multipliers)))
    # Intersect unions of rational intervals in one dimension incrementally.
    current = [(Fraction(0), Fraction(1))]
    for d in mult:
        nxt = []
        for a, b in current:
            for j in range((a*d).__floor__(), (b*d).__ceil__()):
                lo, hi = max(a, Fraction(j, d)), min(b, Fraction(2*j+1, 2*d))
                if lo < hi:
                    nxt.append((lo, hi))
        current = nxt
    return sum((hi-lo for lo, hi in current), Fraction(0))


def run():
    pairs = 0
    for a in range(1, 49):
        for b in range(a, 49):
            common = gcd(a, b)
            m, n = a//common, b//common
            covariance = Fraction(1, m*n) if m%2 and n%2 else 0
            assert exact_joint_lower(a, b) == (1+covariance)/4
            pairs += 1
    print('Shared-coordinate covariance pairs checked', pairs)
    for h in range(1, 8):
        vals = [minimum_supply(h, b, b) for b in range(1, 4)]
        assert vals == [Fraction(1, 2*h)**b for b in range(1, 4)]
        print('H', h, 'exact top mark b=1,2,3', *vals)
    moments = [Fraction(1)]
    for b in range(1, 8):
        moments.append(sum(comb(b, j)*moments[j] for j in range(b))/b)
        r = b+1
        coefficient = Fraction(r**r, 2**(b*r)*factorial(r)*factorial(r-1))*moments[b]
        print('b', b, 'constant relative to exp(gamma)', coefficient)
        if b == 1:
            assert coefficient == Fraction(1, 2)
        if b == 2:
            assert coefficient == Fraction(27*3, 2*64*6*2)
    for patterns, extras in [([(2, 12), (3, 9)], ()), ([(4, 20), (6, 15)], (1,)),
                             ([(6, 12), (18, 8)], (1, 2, 3)), ([(7, 20)], (2, 4)),
                             ([(14, 23)], tuple(range(1, 15)))]:
        g = reduce(gcd, [q for q, _ in patterns])
        top = max(q*h for q, h in patterns)
        eligible = sum(all(2*(c*j % g)<g for c in extras) for j in range(g))
        ds = [q*d for q, h in patterns for d in range(1, h+1)] + list(extras)
        result = all_ones(ds)
        assert result == Fraction(eligible, 2*top)
        print('Compound runs', patterns, extras, 'common top-phase measure', result)


if __name__ == '__main__':
    run()
