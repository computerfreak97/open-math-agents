"""Factor a small selection of complete Dickson windows over the rationals."""
from sympy import Poly, divisor_count, symbols

x = symbols("x")


def trace(m):
    prev, cur = Poly(2, x), Poly(x, x)
    for _ in range(1, m):
        prev, cur = cur, Poly(x, x) * cur - prev
    return cur


def replay():
    checks = 0
    for m in (1, 5, 7, 11, 25, 35):
        d = trace(m)
        factors = {h: (d-h).factor_list()[1] for h in range(-16,17)}
        for h, fs in factors.items():
            if abs(h) >= 3:
                assert len(fs) == 1 and fs[0][1] == 1
                assert fs[0][0].degree() == m
        for j in range(2,17):
            count = sum(e for i in range(19) for _,e in factors[i-j])
            assert count == 12 + 7*divisor_count(m)
            checks += 1
    print(f"{checks} complete window counts and {6*28} irreducible outside levels")


if __name__ == "__main__":
    replay()
