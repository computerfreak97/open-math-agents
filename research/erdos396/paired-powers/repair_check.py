"""Exact compact-bin checks for the partial payment and the threshold layer."""
from fractions import Fraction as Q
from math import comb


def carry_error(n, t):
    return sum(Q(comb(n - 1, j), 2 ** (n - 1)) * abs(2 * t * j - 1)
               for j in range(n))


def check_error():
    checks = 0
    for n in range(2, 120):
        for t in (Q(1, n), Q(2, 2*n+1), Q(1, n+1)):
            error = carry_error(n, t)
            assert max(0, error - 2*t) ** 2 <= t
            checks += 1
    return checks


def check_intensity():
    checks = 0
    for b in (2, 3, 5, 11, 22, 37):
        tail = Q(1)
        for n in range(b, 7*b+2):
            tail -= Q(comb(n-1, b-1), 2**n)
            missed = sum(Q(comb(n, j), 2**n) for j in range(b))
            assert tail == missed
            checks += 1
    return checks


if __name__ == "__main__":
    print("exact absolute carry-error bounds", check_error())
    print("threshold-layer failure/waiting-time identities", check_intensity())
