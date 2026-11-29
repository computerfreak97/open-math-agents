"""Check exact integer prefix cells, the binary obstruction, and the source margins."""

from collections import Counter
from fractions import Fraction
from math import comb, factorial


def height_for_span(p, span):
    j, modulus = 0, 1
    while modulus < span:
        j += 1
        modulus *= p
    return j, modulus


def cut_counts(m, p, j):
    low, high, level, power = 0, 0, 1, p
    while power <= 2 * m:
        cut = 2 * (m % power) >= power
        if level <= j:
            low += cut
        else:
            high += cut
        power *= p
        level += 1
    return low, high


def factorial_order(n, p):
    total = 0
    while n:
        n //= p
        total += n
    return total


def check_cells():
    counts = 0
    cells_checked = 0
    for start, span in [(517, 97), (5001, 263), (6561, 700), (65536, 4096)]:
        primes = [2, 3, 5, 7, 11]
        tops = {p: height_for_span(p, span) for p in primes}
        prefixes = {}
        for m in range(start, start + span):
            cell = tuple(2 * m // power for _, power in tops.values())
            carries = []
            for p in primes:
                j, _ = tops[p]
                low, high = cut_counts(m, p, j)
                assert low + high == factorial_order(2 * m, p) - 2 * factorial_order(m, p)
                carries.append(high)
            assert prefixes.setdefault(cell, carries) == carries
            counts += len(primes)
        assert len(prefixes) <= 3 * len(primes) + 1
        cells_checked += len(prefixes)
    return counts, cells_checked


def check_binary_obstruction():
    total = 0
    for n, j in [(12, 8), (17, 12), (19, 15)]:
        h = j // 2
        supplies = Counter()
        for m in range(2**n, 2**n + 2**j):
            u = (m >> h) << h
            assert m - u < 2**h
            supplies[u.bit_count()] += 1
        exact = {1 + k: (2**h) * comb(j - h, k) for k in range(j - h + 1)}
        assert supplies == exact
        total += 2**j
    return total


def check_constants():
    # This upper bound uses pi > 3.14159265, certified in check_critical.py.
    upper = Fraction(14104741, 10**8)
    assert 16 * upper**2 * Fraction(314159265, 10**8) > 1
    loss = sum((-1)**(j+1) * upper**j / factorial(j) for j in range(1, 8))
    assert loss < Fraction(131552, 10**6)
    for central, target in [(332, 2004), (262, 1304), (513, 3814)]:
        assert Fraction(central, 1000) - loss > Fraction(target, 10000)
    assert Fraction(1000, 144) > 2
    for k in range(2, 100):
        # Power of the normalized second term of the classical derivative estimate.
        slope = Fraction(2**k - 2, 2**(k-2))
        assert slope >= 2
        assert slope * Fraction(4, 5) > Fraction(3, 2)


if __name__ == '__main__':
    counts, cells = check_cells()
    binary = check_binary_obstruction()
    check_constants()
    print(f'{counts} exact carry decompositions in {cells} cells, {binary} binary '
          'obstruction samples, rational source margins and derivative exponents checked')
