"""Compare the soft jump cumulants to the negative-binomial representation."""
from math import comb
from fractions import Fraction as Q


def check(b, order):
    cap = 12*b + 160
    total = Q(0)
    direct = Q(0)
    cumulative = Q(0)
    for n in range(b, cap+1):
        mass = Q(comb(n-1, b-1), 2**n)
        total += mass * Q(2*b, n+1)**order / order
        cumulative += mass
        direct += cumulative * (Q(2*b, n+1)**order - Q(2*b, n+2)**order) / order
    direct += cumulative * Q(2*b, cap+2)**order / order
    assert direct == total


if __name__ == "__main__":
    for b in (2, 3, 5, 8, 13, 21):
        for order in range(1, 7):
            check(b, order)
    print("exact truncated jump/negative-binomial moment comparisons", 36)
