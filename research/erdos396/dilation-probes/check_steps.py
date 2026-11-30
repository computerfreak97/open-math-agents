"""Exact checks for the grid recursion, greedy selection and dyadic loss bounds."""
from decimal import Decimal, localcontext
from fractions import Fraction
from itertools import combinations
from math import comb, prod
from check_runs import all_ones


def subsets(items):
    for count in range(len(items)+1):
        yield from combinations(items, count)


def actual_acceptance(pattern, threshold):
    selected = []
    q = 1
    for p in pattern:
        if p >= threshold*q:
            q *= p
            selected.append(p)
    return tuple(selected)


def selection_test():
    primes = (3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37, 41)
    total = {}
    for pattern in subsets(primes):
        key = actual_acceptance(pattern, 2)
        total[key] = total.get(key, Fraction(0)) + prod(Fraction(1,p-1) for p in pattern)
    factor = prod(Fraction(p-1,p) for p in primes)
    assert sum(total.values())*factor == 1
    for selected, observed in total.items():
        free = [p for p in primes if p not in selected and
                actual_acceptance(sorted((*selected,p)), 2) == selected]
        prediction = prod(Fraction(1,p-1) for p in selected)*prod(Fraction(p,p-1) for p in free)
        assert prediction == observed
    print('Greedy-weight identity: actual subsets', 2**len(primes), 'distinct selected sets', len(total))


def grid_measure(primes, h, s):
    q = prod(primes)
    ds = sorted(q//prod(sub) for sub in subsets(primes) if len(sub)<=h)
    # Every boundary is a multiple of 1/(2Q) and each open cell has equal weight.
    masses = [0]*(1<<len(ds))
    for i in range(2*q):
        mask = sum(1<<j for j,d in enumerate(ds) if ((2*i+1)*d//(2*q))%2 == 0)
        masses[mask] += 1
    # Count cells where all coordinates in a specified collection of tests are low.
    for j in range(len(ds)):
        for mask in range(len(masses)):
            if not mask & (1<<j):
                masses[mask] += masses[mask|(1<<j)]
    return Fraction(sum((-1)**mask.bit_count()*x**s for mask,x in enumerate(masses)), (2*q)**s)


def grid_test():
    cases = 0
    for primes in [(3,), (3, 17), (3, 17, 251), (2, 5, 17, 101)]:
        for h in range(1, len(primes)+1):
            for s in (1, 2, 3):
                now = grid_measure(primes, h, s)
                prev = grid_measure(primes[:-1], h, s)*grid_measure(primes[:-1], h-1, s)
                oldq = prod(primes[:-1]); last = primes[-1]
                assert abs(now-prev) <= Fraction(4*s*sum(prod(sub) for sub in subsets(primes[:-1])), last)
                assert 0<=now<=1
                cases += 1
    print('Exact Haar grid regressions', cases)


def loss_coefficients(ds):
    return [(1 if len(sub)%2 else -1, all_ones(sub)) for sub in subsets(ds) if sub]


def as_decimal(x):
    return Decimal(x.numerator)/Decimal(x.denominator)


def upper_loss(ds, cutoff, terms=100):
    coeffs = loss_coefficients(ds)
    ans = Decimal(0)
    for j in range(2, terms+1):
        hi = min(Fraction(1,j), cutoff)
        if hi <= Fraction(1,j+1):
            continue
        failure = sum(sign*t**(j-1) for sign,t in coeffs)
        ans += as_decimal(failure)*as_decimal(hi*(j+1)).ln()
    # A union bound for the remaining dyadic ranks and a conservative rounding cushion.
    return ans + Decimal(len(ds)*4)*Decimal(2)**(-terms)+Decimal('1e-40')


def marked_bounds():
    with localcontext() as ctx:
        ctx.prec = 65
        for left, right, cutoff in [((1,2),(1,),Fraction(805,10000)),
                                    ((1,2),(1,3),Fraction(6,1000)),
                                    ((1,2,4),(1,),Fraction(12,1000)),
                                    ((1,),(1,),Fraction(14725,100000))]:
            a,b = [upper_loss(ds,Fraction(1,2)) for ds in (left,right)]
            gap = 1-a-b-2*(1+as_decimal(cutoff)).ln()-17*upper_loss((1,),cutoff)-Decimal('1e-40')
            assert gap>0
            print('Quotient multiplier sets',left,right,'cutoff',cutoff,'strict normalized margin exceeds',gap.quantize(Decimal('0.000000001'))-Decimal('0.000000001'))


if __name__ == '__main__':
    selection_test()
    grid_test()
    marked_bounds()
