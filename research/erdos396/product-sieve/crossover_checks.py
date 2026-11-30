"""Finite checks of the algebraic and probability steps in the crossover proof."""

from cmath import exp, pi
from fractions import Fraction
from math import comb, floor, gcd, log, prod, sqrt


def binomial_survivors(tosses, threshold):
    return sum(comb(tosses, count) for count in range(max(0, threshold), tosses + 1))


def check_coupling():
    count = 0
    for power in range(13, 21):
        for exponent_numerator in (1, 2, 3):
            t = Fraction(exponent_numerator, exponent_numerator * (power + 1) + 3)
            for h in range(2, 8 * power):
                x = Fraction(2, 2 * h + 1)
                if x < Fraction(1, 8 * power):
                    continue
                original = floor(1 / x) - 1
                enlarged = floor(1 / ((1 - t) * x)) - 1
                difference = enlarged - original
                assert 0 <= difference <= 10
                assert binomial_survivors(enlarged, power) <= (
                    binomial_survivors(original, power - 12) << difference
                )
                count += 1
    return count


def check_prefixes():
    count = 0
    for n in range(4, 10001):
        value = n
        primes = []
        p = 2
        while p * p <= value:
            while value % p == 0:
                primes.append(p)
                value //= p
            p += 1
        if value > 1:
            primes.append(value)
        primes.reverse()
        target = sqrt(0.67 * n)
        candidates = [
            k for k in range(1, len(primes) + 1)
            if prod(primes[: k - 1]) <= target < prod(primes[:k])
        ]
        assert len(candidates) == 1
        k = candidates[0]
        u, v = prod(primes[:k]), prod(primes[k:])
        assert u * v == n and target < u <= target * max(primes)
        count += 1
    return count


def check_rectangles():
    count = 0
    for rows, cols in ((3, 18), (7, 11), (16, 5), (17, 19)):
        for denominator in range(2, 17):
            for numerator in range(1, denominator):
                if gcd(numerator, denominator) != 1:
                    continue
                theta = numerator / denominator + 0.33 / denominator**2
                a = [exp(2j * pi * 0.27 * r**2) for r in range(rows)]
                b = [exp(2j * pi * 0.11 * c**3) for c in range(cols)]
                total = sum(a[r] * b[c] * exp(2j * pi * theta * r * c)
                            for r in range(rows) for c in range(cols))
                pair_bound = rows * cols * (rows + 2 * sum(
                    min(rows, 1 / (2 * abs(h * theta - round(h * theta))))
                    for h in range(1, cols)
                ))
                assert abs(total)**2 <= pair_bound + 1e-7
                count += 1
    return count


def check_gap_bounds():
    count = 0
    for b in (10**12, 10**20, 10**30, 10**50):
        transition = b**0.75 * log(b)
        for lam in (0.1, 0.49, 0.5, 0.51, 1, 5, 25):
            u = lam / b
            ideal = min(1, 1 / (2 * b * u))**18
            lower = min(1, 1 / ((2 * b + transition) * u))**18
            upper = min(1, 1 / ((2 * b - transition) * u))**18
            assert lower <= ideal * (1 + 1e-14)
            assert ideal <= upper * (1 + 1e-14)
            count += 1
    return count


if __name__ == "__main__":
    print("exact binomial coupling comparisons", check_coupling())
    print("canonical prefix checks", check_prefixes())
    print("weighted rectangular Cauchy comparisons", check_rectangles())
    print("normalized finite cutoff brackets", check_gap_bounds())
