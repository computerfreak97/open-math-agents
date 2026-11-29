"""Replay the sharp obstruction multiplier and Salofe's mixed window with the Python standard library."""

from math import comb, factorial, gcd, isqrt, lcm, prod

N = 70020105129170771310930252
REFERENCE_FACTORS = [
    [(2, 2), (3, 1), (347, 1), (11489, 1), (11461433, 1), (127699997339, 1)],
    [(29, 1), (137, 1), (2579517293, 1), (6832281470059, 1)],
    [(2, 1), (5, 3), (7, 1), (51383, 1), (2279447, 1), (341614073503, 1)],
    [(3, 3), (11, 1), (19, 1), (4201, 1), (41023, 1), (144103, 1), (499642747, 1)],
    [(2, 3), (89, 1), (6481, 1), (4036171, 1), (3759509492579, 1)],
    [(829, 1), (7129, 1), (390809, 1), (1051277, 1), (28837519, 1)],
    [(2, 1), (3, 1), (13, 1), (379, 1), (40639, 1), (56040433, 1), (1040026609, 1)],
    [(5, 1), (127, 1), (150077, 1), (4814779, 1), (152601406289, 1)],
    [(2, 2), (107, 1), (12583, 1), (95717, 1), (667103, 1), (203616431, 1)],
    [(3, 1), (7, 1), (140729, 1), (4205234533, 1), (5634166019, 1)],
    [(2, 1), (163, 1), (1373, 1), (10301, 1), (31055489, 1), (489009011, 1)],
    [(41, 1), (191, 1), (5503, 1), (22907, 1), (53309, 1), (1330568599, 1)],
    [(2, 6), (3, 2), (5, 1), (35083, 1), (184157, 1), (3763096156583, 1)],
    [(71, 1), (79, 1), (8963, 1), (407707, 1), (3416140735031, 1)],
    [(2, 1), (11, 1), (151, 1), (157, 1), (5009, 1), (9531773, 1), (2811892771, 1)],
    [(3, 1), (563, 1), (5351, 1), (1183993, 1), (6543483673931, 1)],
    [
        (2, 2),
        (7, 1),
        (17, 1),
        (23, 1),
        (293, 1),
        (227719, 1),
        (230203, 1),
        (416399407, 1),
    ],
    [(5, 1), (43, 2), (47, 1), (15754457, 1), (10228561149857, 1)],
]


def prime(p):
    """Deterministic Miller–Rabin below 2^64, using the seven standard bases."""
    assert 2 <= p < 2**64
    if p == 2:
        return True
    if p % 2 == 0:
        return False
    s = 0
    d = p - 1
    while d % 2 == 0:
        d //= 2
        s += 1
    for base in (2, 325, 9375, 28178, 450775, 9780504, 1795265022):
        if base % p == 0:
            continue
        r = pow(base, d, p)
        if r in (1, p - 1):
            continue
        for i in range(s - 1):
            r = r * r % p
            if r == p - 1:
                break
        else:
            return False
    return True


def valuation(n, p):
    assert n > 0
    k = 0
    while n % p == 0:
        k += 1
        n //= p
    return k


def legendre(n, p):
    s = 0
    while n:
        n //= p
        s += n
    return s


def kummer(n, p):
    v = c = 0
    while n:
        n, r = divmod(n, p)
        c = (2 * r + c) // p
        v += c
    return v


def multiplier(old, new):
    result = 1
    for j in new:
        value = j * comb(2 * j - 1, j - 1)
        for t in new:
            if t != j:
                value *= abs(t - j)
        for t, k in old.items():
            value *= abs(t - j) ** k
        result = lcm(result, value)
    return result


def check_seed():
    demands = {}
    for i, row in enumerate(REFERENCE_FACTORS):
        assert prod(p**e for p, e in row) == N - i
        for p, e in row:
            assert prime(p)
            demands[p] = demands.get(p, 0) + e
    for p, d in demands.items():
        supply = kummer(N, p)
        assert supply == legendre(2 * N, p) - 2 * legendre(N, p) >= d
    print(
        "downward width 18:",
        len(demands),
        "prime valuations,",
        sum(kummer(N, p) == d for p, d in demands.items()),
        "tight",
    )
    # For the relative mixed obstruction, every possible prime divides M.
    old = {-i: 1 for i in range(18)}
    m = multiplier(old, range(1, 26))
    for p in range(2, 50):
        if not prime(p):
            continue
        while m % p == 0:
            m //= p
        d = sum(valuation(N + j, p) for j in range(-17, 26))
        assert d <= kummer(N, p)
    assert m == 1
    bottom = 7789946459403533897
    assert prime(bottom) and (N - 18) % bottom == 0 and kummer(N, bottom) == 0
    assert sum(valuation(N + j, 2) for j in range(-17, 27)) == 44 and kummer(N, 2) == 43
    bad = 173808565282829
    assert prime(bad) and (N + 1) % bad == 0 and kummer(N + 1, bad) == 0
    x = isqrt(24 * N - 23)
    assert x * x == 24 * N - 23
    print("fixed center:", N, "offsets -17 through +25, both extensions fail")
    print("square relation: 24n-23 =", x, "squared")
    print(
        "direct-split shifts",
        [
            i
            for i in range(19)
            if 24 * i >= 23 and isqrt(24 * i - 23) ** 2 == 24 * i - 23
        ],
    )


def check_shapes():
    shapes = [
        ({}, [1, 2, 4]),
        ({0: 1}, [1, 2, 3, 4]),
        ({-2: 3, 0: 2, 4: 1}, [1, 3, 7]),
        ({-5: 2, 3: 3}, [2, 4, 8]),
    ]
    for old, new in shapes:
        M = multiplier(old, new)
        for n in range(8, 400):
            b = comb(2 * n, n)
            P = prod((n + s) ** w for s, w in old.items())
            F = prod(n + j for j in new)
            E = (P * F // gcd(P * F, b)) // (P // gcd(P, b))
            assert M % E == 0
        for p in range(2, 60):
            if not prime(p):
                continue
            e = 10
            while p**e <= 3 * max([1] + new + list(map(abs, old))):
                e += 1
            vmax = 0
            for j in new:
                n = p**e - j
                d = sum(w * valuation(n + s, p) for s, w in old.items())
                f = sum(valuation(n + t, p) for t in new)
                s = kummer(n, p)
                vmax = max(vmax, max(0, d + f - s) - max(0, d - s))
            assert vmax == valuation(M, p), (old, new, p, vmax, valuation(M, p))
    print(
        "four mixed offset patterns: integer divisibility and prime extremizers checked"
    )
    for h in range(1, 40):
        assert multiplier({}, range(1, h + 1)) == factorial(2 * h - 1) // factorial(
            h - 1
        )
    print("super-Catalan consecutive constants checked through h=39")


if __name__ == "__main__":
    check_seed()
    check_shapes()
