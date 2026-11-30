"""Check the finite rational traces and constants in PrimePowerRankDensity.md."""
from fractions import Fraction
from math import gcd


def valuation(n, prime):
    assert n > 0
    count = 0
    while n % prime == 0:
        count += 1
        n //= prime
    return count


def trace(z, residue, binary=Fraction(1)):
    binary_cost = ternary_cost = 0
    for step in range(1, 30):
        binary_shift = binary + 1
        ternary_shift = z + 1
        assert binary_shift.denominator % 2 and ternary_shift.denominator % 3
        u = valuation(binary_shift.numerator, 2)
        b = valuation(ternary_shift.numerator, 3)
        scale = 2**u * 3**b
        residue = (residue + 1) * pow(scale, -1, 5) % 5
        binary, z = binary_shift / scale, ternary_shift / scale
        binary_cost += u
        ternary_cost += b
        if not residue:
            return step, binary_cost, ternary_cost
    raise AssertionError("trace did not finish")


def check():
    for ternary, residue, expected in [
        (Fraction(1, 2), 1, (4, 6, 2)),
        (Fraction(1, 2), 3, (2, 3, 1)),
        (Fraction(2), 1, (3, 4, 4)),
        (Fraction(2), 2, (13, 22, 13)),
    ]:
        result = trace(ternary, residue)
        assert result == expected
        print(ternary, residue, result)
    for binary, residue, expected in [(Fraction(1, 3), 2, (3, 5, 3)), (Fraction(3), 3, (5, 8, 2))]:
        result = trace(Fraction(1), residue, binary)
        assert result == expected
        print(binary, residue, result)
    assert Fraction(2) / Fraction(4, 3)**4 == Fraction(81, 128)
    assert 2**4 * 14**50 < 15**50
    for h in range(1, 128):
        D = 3**h
        a = 1 if h % 2 else (7 if h == 2 else 11)
        assert a < D and a % 2 and gcd(a, D) == 1 and valuation(a + D, 2) % 2 == 0
        if h <= 7:
            orbit = set()
            x = a
            while x not in orbit:
                orbit.add(x)
                x = (x + (D if x % 2 else 0)) // 2
            assert len(orbit) == 2 * 3 ** (h - 1)
    smallest_payment_probability = Fraction(2, 3**4) / (1 - Fraction(1, 3**4))
    assert smallest_payment_probability == Fraction(1, 40)
    assert Fraction(2, 1) / Fraction(3, 2)**4 == Fraction(32, 81)
    assert 3 * 39**50 < 40**50
    for N in range(1, 128):
        H = 4 * (N + 1)
        guard = (N + 2) * (3**H + 3) * (2 + 2 * H)
        assert 5**(20 * (N + 1)) >= guard + 2 * H + 5
    print("All six traces and the numerical inequalities passed.")


if __name__ == "__main__":
    check()
