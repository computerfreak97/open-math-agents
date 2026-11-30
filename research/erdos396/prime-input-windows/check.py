"""Finite checks for input multiplicity, carry counts, and the lower obstruction."""

from collections import Counter
from fractions import Fraction
from functools import lru_cache
from itertools import product
from math import comb, gcd, prod


@lru_cache(None)
def factor(n):
    factors = []
    base = 2
    while base * base <= n:
        if n % base == 0:
            power = 0
            while n % base == 0:
                n //= base
                power += 1
            factors.append((base, power))
        base += 1
    if n > 1:
        factors.append((n, 1))
    return tuple(factors)


def carries(n, p):
    answer = 0
    incoming = 0
    while n:
        n, digit = divmod(n, p)
        incoming = (2 * digit + incoming) // p
        answer += incoming
    return answer


def vfact(n, p):
    answer = 0
    while n:
        n //= p
        answer += n
    return answer


def window(n, width):
    return prod(range(n-width+1, n+1))


def decorations(n, sources, width, power, bound):
    accumulated = Counter()
    direct = 1
    for h in sources:
        for p, e in factor(n-h):
            if width <= p <= bound:
                value = window(p, width)
                direct *= value**(power*e)
                for q, local in factor(value):
                    accumulated[q] += power*e*local
    assert direct == prod(q**e for q, e in accumulated.items())
    return direct, accumulated


def products():
    checked = 0
    shared = 0
    for n in range(40, 800):
        binomial = comb(2*n, n)
        for width, power in product((2, 3, 4), (1, 2)):
            d, demand = decorations(n, (0, 1, 4), width, power, 19)
            v = n*(n-1)*(n-3)
            retained = gcd(v, binomial)
            assert all(carries(n, q) == vfact(2*n, q)-2*vfact(n,q) for q in demand)
            canonical = binomial % (retained*d) == 0
            local = all(carries(n,q) >= e+dict(factor(retained)).get(q, 0)
                        for q, e in demand.items())
            assert canonical == local
            if binomial % d == 0 and not canonical:
                shared += 1
            checked += 1
    assert shared > 0
    print(checked, "retained-divisor and input-window products;", shared, "shared-prime shortfalls")


@lru_cache(None)
def tree(p, width, depth):
    if p < width or depth == 0:
        return Counter()
    step = Counter(dict(factor(window(p, width))))
    total = step.copy()
    if depth > 1:
        for q, e in step.items():
            total.update({s: e*v for s, v in tree(q,width,depth-1).items()})
    return total


def tree_bounds():
    checked = 0
    for p in (2,3,5,7,11,13,17,19,23,29,31,37,41,43):
        for width, depth in product(range(2,6),range(1,5)):
            factors = tree(p,width,depth)
            assert all(q<=p for q in factors)
            degree = sum(width**j for j in range(1,depth+1))
            assert prod(q**e for q,e in factors.items()) <= p**degree
            checked += 1
    print(checked, "iterated prime-window size and largest-base bounds")


def digit_checks():
    checked = 0
    for p,q in product((2,3,5,7,11), (2,3,5,7,11)):
        for h in (-4,0,1,7):
            j = 3
            period = q**j
            n = h+p*(10+2*period)
            residues = [((n+p*t)//p if q==p else n+p*t) % period for t in range(period)]
            assert len(set(residues)) == period
            for t, digits in enumerate(residues):
                nn = n+p*t
                forced = 0
                for _ in range(j):
                    digits, digit = divmod(digits,q)
                    forced += 2*digit>=q
                assert carries(nn,q) >= forced
            checked += period
    print(checked, "complete conditional digit strings and forced-carry bounds")


def no_carry_count():
    checks = 0
    for p in (5,7,11,13,17):
        for J in (2,3,4):
            period = p**(J-1)
            for top in range(1, (p-1)//2+1):
                lo = top*period
                count = sum(carries(p*n,p)==0 for n in range(lo,lo+period))
                assert count==((p+1)//2)**(J-1)
                assert Fraction(count,period)>=Fraction(1,2**(J-1))
                checks += 1
    print(checks, "zero-carry full-period obstruction counts")


if __name__=="__main__":
    products()
    tree_bounds()
    digit_checks()
    no_carry_count()
