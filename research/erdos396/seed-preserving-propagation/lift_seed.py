"""Build a unit parameter class retaining every prime in the seed's original 19 rows.

For all parameters in the class, doubling the new center supplies the full squared
window demand at these fixed primes. Every congruence is checked by modular arithmetic.
"""

from collections import Counter
from math import gcd, prod
from pathlib import Path
import runpy

seed = runpy.run_path(
    str(
        Path(__file__).resolve().parents[1]
        / "positive-shift-obstructions"
        / "verify.py"
    )
)
center = seed["N"]
rows = seed["REFERENCE_FACTORS"]
width = len(rows)
coefficient = center - width
degree = 101
multiplicity = 2
bottom_primes = [2, 3, 311, 4817, 7789946459403533897]
assert prod(bottom_primes) == coefficient
assert all(seed["prime"](p) for p in bottom_primes)
demands = Counter(bottom_primes)
for row in rows:
    demands.update(dict(row))


def local_certificate(p, demand):
    slope_order = seed["valuation"](coefficient * degree, p)
    t, k = 1, slope_order + 1
    while p ** (k + slope_order) <= 2 * center:
        k += 1
    first_k = k
    missing = max(0, demand - seed["kummer"](center, p))
    for _ in range(missing):
        high_power = p ** (k + slope_order)
        modulus = high_power * p
        current = (coefficient * pow(t, degree, modulus) + width) % modulus
        unit = coefficient * degree // p**slope_order * pow(t, degree - 1, p) % p
        digit = (p - 1 - current // high_power) * pow(unit, -1, p) % p
        t += digit * p**k
        actual = (coefficient * pow(t, degree, modulus) + width) % modulus
        assert actual // high_power == p - 1
        k += 1
    height = k + slope_order
    modulus = p**height
    low_center = (coefficient * pow(t, degree, modulus) + width) % modulus
    assert low_center % p ** (first_k + slope_order) == center
    supply = sum(2 * (low_center % p**j) >= p**j for j in range(1, height + 1))
    assert supply >= demand
    assert (
        sum(seed["valuation"](low_center - j, p) for j in range(width + 1))
        * multiplicity
        == demand
    )
    return t, p**k, missing, height


parameter, period = 0, 1
certificate = {}
for prime, total in sorted(demands.items()):
    residue, modulus, extra, height = local_certificate(prime, multiplicity * total)
    assert gcd(period, modulus) == 1
    adjustment = (residue - parameter) * pow(period, -1, modulus) % modulus
    parameter += adjustment * period
    period *= modulus
    certificate[prime] = (residue, modulus, extra, height)
assert 0 <= parameter < period and gcd(parameter, period) == 1
for prime, (residue, modulus, _, _) in certificate.items():
    assert parameter % modulus == residue

print("Fixed primes", len(certificate), "row width", width + 1, "power", multiplicity)
print(
    "Parameter residue bits",
    parameter.bit_length(),
    "modulus bits",
    period.bit_length(),
)
print(
    "Primes needing extra high carries",
    sum(extra > 0 for _, _, extra, _ in certificate.values()),
)
print(
    "New high carries prescribed", sum(extra for _, _, extra, _ in certificate.values())
)
print("Flanking-prime lift", certificate[7789946459403533897])
