"""Replay exact and projected period classes at Salofe's linked Pell seed."""

from collections import Counter, defaultdict
from math import gcd, isqrt, lcm

C = 70020105129170771310930252
X = 40993688820355
Z = 4 * 15579892918807067794 - 31159785837609641327
K = X * X - 3 * Z * Z
Y, z = 7000, 29
spf = list(range(Y + 3))
for p in range(2, isqrt(Y + 2) + 1):
    if spf[p] == p:
        for k in range(p * p, Y + 3, p):
            if spf[k] == k:
                spf[k] = p
primes = [p for p in range(2, Y + 2) if spf[p] == p]
A = 12
for p in primes:
    if p > z:
        break
    h = p
    while h * p <= Y + 1:
        h *= p
    A = lcm(A, h)


def mul(a, b, q):
    return ((a[0] * b[0] + 3 * a[1] * b[1]) % q, (a[0] * b[1] + a[1] * b[0]) % q)


def power(a, n, q):
    b = (1, 0)
    while n:
        if n % 2:
            b = mul(b, a, q)
        a = mul(a, a, q)
        n //= 2
    return b


def lucas_trace(n, trace, norm):
    """Sum of n-th powers of the roots of x²−trace*x+norm."""
    if n == 0:
        return 2
    if n == 1:
        return trace
    a, b = 2, trace
    for _ in range(2, n + 1):
        a, b = b, trace * b - norm * a
    return b


forbidden = defaultdict(set)
composite = defaultdict(set)
raw = {}
stats = Counter()
for q in primes:
    if q <= 3 or q > Y or K % q == 0 or any((C - j) % q == 0 for j in range(19)):
        continue
    r = q - 1 if pow(3, (q - 1) // 2, q) == 1 else q + 1
    factors = []
    m = r
    while m > 1:
        p = spf[m]
        factors.append(p)
        m //= p
    for p in factors:
        if r % p == 0 and power((2, 1), r // p, q) == (1, 0):
            r //= p
    step = power((2, 1), A % r, q)
    raw[q] = (step, pow(24, -1, q))
    order = r // gcd(r, A)
    if order == 1:
        continue
    assert q % order in (1, order - 1)
    first = spf[order]
    second = order // first
    assert first > z and (second == 1 or spf[second] == second)
    classes = forbidden if second == 1 else composite
    pos = (X % q, Z % q)
    hits = []
    for v in range(order):
        j = ((pos[0] * pos[0] + 23) * raw[q][1]) % q
        if j < 19:
            hits.append((v, j))
            if second == 1 and first <= 101:
                # At a hit x²=24j−23. The P-th powers of both seed coordinates agree.
                start = lucas_trace(first, 4 * X * X - 2 * K, K * K)
                target = lucas_trace(first, 4 * (24 * j - 23) - 2 * K, K * K)
                value = start - target
                assert value and value % q == 0
                stats["exact integer Lucas tests"] += 1
        pos = mul(pos, step, q)
    assert pos == (X % q, Z % q) and len(hits) <= 4 * 19
    if hits:
        classes[order].update(v for v, j in hits)
        stats[
            "single"
            if second == 1
            else ("square" if first == second else "distinct pair")
        ] += 1

survivors = [
    n
    for n in range(1, 20001)
    if all(n % p not in excluded for p, excluded in forbidden.items())
]
final = [
    n
    for n in survivors
    if all(n % r not in excluded for r, excluded in composite.items())
]
assert final and len(final) < len(survivors)
for n in final[:: max(1, len(final) // 80)]:
    for q, (step, inv) in raw.items():
        x, _ = mul((X, Z), power(step, n, q), q)
        assert (x * x + 23) * inv % q >= 19
print("Y, small core:", Y, z)
print("Active periods and exact integer tests:", dict(stats))
print(
    "Survivors before and after composite tests among 20000:",
    len(survivors),
    len(final),
)
