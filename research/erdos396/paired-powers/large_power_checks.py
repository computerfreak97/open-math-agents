"""Check the stopping envelopes and the two-anchor frequency separation."""

from itertools import product
from math import comb, gcd


def one_row(bits, large_count, cap, degree, giant):
    if giant:
        return 0, 0, 0
    success = int(all(bits))
    if large_count >= cap:
        return success, int(all(bits[:cap])), 0
    accepted = int(all(bits[:large_count]))
    failures = sum(1 - bit for bit in bits[large_count:])
    upper = accepted * sum((-1)**j * comb(failures, j)
                           for j in range(min(failures, degree) + 1))
    lower = upper - accepted * (comb(failures, degree) if failures >= degree else 0)
    return success, upper, lower


def check_envelopes():
    distinct = set()
    cases = 0
    for n in range(9):
        for bits in product((0, 1), repeat=n):
            for large_count in range(n + 1):
                for cap in (1, 2, 3):
                    for degree in (2, 4, 6):
                        values = one_row(bits, large_count, cap, degree, False)
                        success, upper, lower = values
                        assert lower <= success <= upper and upper >= 0
                        distinct.add(values)
                        cases += 1
    distinct.add(one_row((1, 1), 1, 2, 2, True))
    for s1, u1, v1 in distinct:
        for s2, u2, v2 in distinct:
            low_product = u1 * u2 - (u1 - v1) * u2 - u1 * (u2 - v2)
            assert low_product <= s1*s2 <= u1*u2
    return cases, len(distinct)**2


def check_frequencies():
    cases = 0
    for a in range(17, 30):
        for b in range(17, 30):
            if gcd(a, b) != 1:
                continue
            for u, v in product(range(-8, 9), repeat=2):
                assert (a*u + b*v == 0) == (u == v == 0)
                cases += 1
    return cases


if __name__ == "__main__":
    print("single-row envelopes and distinct paired-envelope checks", *check_envelopes())
    print("coprime candidate frequency comparisons", check_frequencies())
