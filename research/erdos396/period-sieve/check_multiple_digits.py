"""Check digit permutations around the multiplicity-six trace root on fixed local balls."""


def power(m, modulus):
    """Return (2 + sqrt(3))**m in the quadratic algebra modulo modulus."""
    value = (1, 0)
    factor = (2, 1)

    def multiply(left, right):
        a, b = left
        c, d = right
        return ((a * c + 3 * b * d) % modulus, (a * d + b * c) % modulus)

    while m:
        if m % 2:
            value = multiply(value, factor)
        factor = multiply(factor, factor)
        m //= 2
    return value


def valuation(n, p, cap):
    for e in range(cap):
        if n % p:
            return e
        n //= p
    return cap


def test():
    balls = 0
    residues = 0
    tails = 0
    for p in (5, 7, 11, 13, 17, 19):
        d = next(m for m in range(1, p + 2) if power(m, p) == (1, 0))
        ceiling = 40
        ring = p**ceiling
        u, v = power(d, ring)
        h = min(valuation(u - 1, p, ceiling), valuation(v, p, ceiling))
        # At m = dp*t, exactly t = 0 modulo p² reaches depth h+3.
        deep = []
        for t in range(p**2):
            u, v = power(d * p * t, p ** (h + 3))
            if (u, v) == (1, 0):
                deep.append(t)
        assert deep == [0]
        tails += 1

        for k in (2, 3, 4):
            # Trace minus 2 has multiplicity two in Z-1. Its k-th power
            # has multiplicity 2k. Points in the last two classes sit
            # at or above the initial depth h+1 of the parent class.
            for start, step in ((d, d * p**2), (d * p, d * p**3),
                                (d * p**2, d * p**3)):
                root_depth = h + valuation(start // d, p, ceiling)
                unit_step = h + valuation(step // d, p, ceiling)
                free_depth = unit_step + (2 * k - 1) * root_depth
                modulus = p ** (free_depth + 2)

                def endpoint(t):
                    scalar, _ = power(start + step * t, modulus)
                    return pow(2 * scalar - 2, k, modulus)

                initial = endpoint(0)
                digits = set()
                for t in range(p**2):
                    diff = (endpoint(t) - initial) % modulus
                    assert diff % p**free_depth == 0
                    digits.add(diff // p**free_depth)
                assert len(digits) == p**2
                balls += 1
                residues += len(digits)
    print(f"{balls} complete two-digit permutations, {residues} residues, "
          f"{tails} unique deep-root tails")


if __name__ == "__main__":
    test()
