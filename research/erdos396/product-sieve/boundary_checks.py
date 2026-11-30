"""Replay the local character support and the negative-binomial transition."""

from cmath import exp as complex_exp
from math import comb, exp, floor, gcd, lgamma, log, pi, sqrt
from fractions import Fraction


def cyclic_logs(prime):
    modulus = prime**2
    order = prime * (prime - 1)
    for generator in range(2, modulus):
        if gcd(generator, modulus) != 1:
            continue
        logs = {}
        value = 1
        for power in range(order):
            if value in logs:
                break
            logs[value] = power
            value = value * generator % modulus
        if len(logs) == order:
            return logs
    raise AssertionError(prime)


def check_primitive_support():
    transforms = 0
    for p in (3, 5, 7, 11, 13):
        mod = p**2
        order = p * (p - 1)
        logs = cyclic_logs(p)
        for d in range(1, p):
            for h in (1, p - 1):
                support = []
                for k in range(order):
                    coefficient = sum(
                        complex_exp(2j * pi * (h * z / mod - k * logs[z] / order))
                        for z in range(d, mod, p)
                    ) / order
                    if abs(coefficient) > 1e-9:
                        assert k % p != 0
                        assert abs(abs(coefficient) - 1 / (p - 1)) < 1e-9
                        support.append(k)
                    transforms += 1
                assert len(support) == p - 1
    return transforms


def check_waiting_time():
    count = 0
    for b in range(1, 15):
        for h in range(b, 50):
            success = Fraction(sum(comb(h, k) for k in range(b, h + 1)), 2**h)
            waiting = sum(Fraction(comb(n - 1, b - 1), 2**n) for n in range(b, h + 1))
            assert success == waiting
            count += 1
    return count


def waiting_expectation(b, u):
    sigma = sqrt(2 * b)
    left = max(b, floor(2 * b - 18 * sigma))
    right = floor(2 * b + 18 * sigma)
    total = 0.0
    for n in range(left, right + 1):
        mass = exp(lgamma(n) - lgamma(b) - lgamma(n - b + 1) - n * log(2))
        total += mass * max(0.0, log(u * (n + 1)))
    return total


if __name__ == "__main__":
    print("local character coefficients checked", check_primitive_support())
    print("exact waiting-time/binomial comparisons", check_waiting_time())
    for b in (500, 2000, 8000, 32000):
        centered = sqrt(2 * b) * waiting_expectation(b, 1 / (2 * b))
        correction = b * (waiting_expectation(b, 1 / b) - log(2))
        assert abs(centered - 1 / sqrt(2 * pi)) < 1 / sqrt(b)
        assert abs(correction - 0.25) < 0.0025
        print(f"b={b}, boundary coefficient={centered:.7f}, upper correction={correction:.7f}")
