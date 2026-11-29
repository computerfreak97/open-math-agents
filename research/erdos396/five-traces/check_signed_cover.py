"""Construct signed covers and verify the congruence assignments and a prime index."""

from math import gcd, isqrt
from subprocess import run


def primes_upto(n):
    prime = bytearray(b"\x01") * (n + 1)
    prime[:2] = b"\x00\x00"
    for p in range(2, isqrt(n) + 1):
        if prime[p]:
            prime[p * p :: p] = bytes((n - p * p) // p + 1)
    return [p for p, flag in enumerate(prime) if flag]


def cover(x, y, h, prime_index=False):
    primes = primes_upto(4 * x)
    divisor = {}
    residue = {}
    for q in primes:
        if q > x // 2:
            break
        r = -1 if q <= y else 1
        residue[q] = r % q
        for k in range(-h + (h + r) % q, h + 1, q):
            divisor[k] = q
    rest = [k for k in range(-h, h + 1) if k and k not in divisor]
    extra = [p for p in primes if x // 2 < p <= x]
    for k in rest:
        q = next(p for p in extra if k % p)
        extra.remove(q)
        residue[q] = pow(k, -1, q)
        divisor[k] = q
    aux = next(q for q in primes if q > 2 * x)
    residue[aux] = aux - 1
    a, mod = 0, 1
    for p, r in residue.items():
        a += mod * ((r - a) * pow(mod, -1, p) % p)
        mod *= p
    assert gcd(a, mod) == 1 and all(a % p == r for p, r in residue.items())
    assert all(
        (k * residue[divisor[k]] - 1) % divisor[k] == 0 for k in range(-h, h + 1) if k
    )
    print(
        "x, y, H, separately covered signed k, CRT bits:",
        x,
        y,
        h,
        len(rest),
        mod.bit_length(),
    )
    if prime_index:
        source = f"a={a}; m={mod}; while(!isprime(a),a+=m); print(a)\n"
        result = run(
            ["gp", "-q", "-f"], input=source, text=True, capture_output=True, check=True
        )
        ell = int(result.stdout.strip())
        assert (ell - a) % mod == 0 and ell > 2 * x
        for k in range(-h, h + 1):
            if k:
                q = divisor[k]
                assert abs(k * ell - 1) > q and (k * ell - 1) % q == 0
        print("PARI-certified prime index, all signed products checked:", ell, 2 * h)


cover(43, 5, 20, prime_index=True)
cover(50000, 17, 64000)
