"""Bounded exact replays of the local algebra, using independent integer valuations."""

from fractions import Fraction
from math import comb, prod


def valuation(a, p):
    assert a > 0
    result = 0
    while a % p == 0:
        a //= p
        result += 1
    return result


def carry(n, p):
    result = 0
    q = p
    while q <= 2 * n:
        result += (2 * n // q) - 2 * (n // q)
        q *= p
    return result


def test_fixed_divisor(p, depth):
    limit = p**depth
    supply = [carry(n, p) for n in range(limit + 1)]
    for e in range(1, 5):
        if p == 2 and e == 1:
            assert min(supply[1:]) >= 1
            continue
        scale = p ** (e - 1)
        max_fraction = Fraction(1, scale if p == 2 else scale + 1)
        previous = 0
        for n in range(1, limit + 1):
            if supply[n] < e:
                assert n - previous - 1 <= n * max_fraction + 1
                previous = n
        if p == 2:
            start, end = (scale-1)*limit//scale+1, limit-1
        else:
            start, end = limit//2+1, (scale+1)*limit//(2*scale)-1
        assert start <= end
        assert min(supply[start:end+1]) >= e
        assert Fraction(end-start+1, end) >= max_fraction - Fraction(3, end)


def test_periodic(p, w, b, H):
    exponents = []
    for j in range(1, H+1):
        demand = b * valuation(prod(range(j, j+w)), p)
        exponents.append(demand + carry(j-1, p) + valuation(2*j-1, p))
    for k in range(1, max(exponents) + 2):
        modulus = p**k
        if modulus <= 2 * (H+w):
            continue
        for j, threshold in enumerate(exponents, 1):
            for multiple in [1, 2, 4, 2*p+1]:
                n = multiple*modulus - j
                demand = b * valuation(prod(range(n-w+1, n+1)), p)
                attained = carry(n, p) - demand
                assert attained >= k - threshold
                if multiple == 1:
                    assert attained == k - threshold


def test_digit_variance(p):
    nwords = 0
    for digits in range(1, 6):
        carry_counts = [carry(n, p) for n in range(p**digits)]
        if p == 2:
            counts = [comb(digits, k) for k in range(digits+1)]
        else:
            a, g = (p+1)//2, (p-1)//2
            states = {(0, 0): 1}
            for _ in range(digits):
                nxt = {}
                for (c, s), count in states.items():
                    for cp in [0, 1]:
                        key = (cp, s+cp)
                        nxt[key] = nxt.get(key, 0) + count*(a if c == cp else g)
                states = nxt
            counts = [sum(states.get((c, k),0) for c in [0,1])
                      for k in range(digits+1)]
        assert [carry_counts.count(k) for k in range(digits+1)] == counts
        nwords += len(carry_counts)
    return nwords


if __name__ == "__main__":
    words = 0
    for p, depth in [(2, 14), (3, 9), (5, 6), (7, 5), (11, 5)]:
        for n in range(1, 126):
            assert carry(n, p) == valuation(comb(2*n, n), p)
        test_fixed_divisor(p, depth)
        for w in [1, 4, 19]:
            for b in [1, 2, 3]:
                test_periodic(p, w, b, 55)
        words += test_digit_variance(p)
    print(f"Fixed-divisor meshes, 45 alignment tables, and {words} exact base words pass.")
