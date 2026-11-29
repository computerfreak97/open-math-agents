"""Replay a finite-prime certificate on a Pell orbit through Salofe's seed."""
from collections import Counter
from math import lcm, prod
from pathlib import Path
from runpy import run_path

seed = run_path(str(Path(__file__).resolve().parents[1] / "positive-shift-obstructions" / "verify.py"))
c = seed["N"]
x0 = 40993688820355
l0, m0 = 15579892918807067794, 4494261
h = 2 * l0 - m0
z0 = 4 * l0 - h
assert x0 * x0 == 24 * c - 23 and c - 18 == l0 * m0
assert x0*x0 - 3*z0*z0 == 409 - 3*h*h
roots = [(j, u) for j in range(19) for u in range(21) if u*u == 24*j - 23]
assert roots == [(1, 1), (2, 5), (3, 7), (6, 11), (8, 13), (13, 17), (16, 19)]
assert [(j,u) for j,u in roots if (x0-u)%12 == 6] == [(1,1),(8,13)]

factors = Counter([2,3,311,4817,7789946459403533897])
assert prod(factors) == c-18
for row in seed["REFERENCE_FACTORS"]:
    factors.update(dict(row))
assert len(factors) == 88
for p in factors:
    assert seed["prime"](p)

def mul(v, w, mod):
    a, b = v
    d, e = w
    return (a*d + 3*b*e) % mod, (a*e + b*d) % mod

def unit_power(v, exponent, mod):
    result = (1,0)
    while exponent:
        if exponent & 1:
            result = mul(result, v, mod)
        v = mul(v, v, mod)
        exponent >>= 1
    return result

def power_above(p, value):
    result = 1
    while result <= value:
        result *= p
    return result

# M fixes exact seed values far beyond the last original Kummer cut.
order = lcm(24, *(p*p-1 for p in factors))
M = order * prod(power_above(p, 48*c*x0*z0) for p in factors)
target, period = 0, 1
records = {}
for p, demand in sorted(factors.items()):
    missing = max(0, 2*demand - seed["kummer"](c,p))
    # Compute the p-adic depth of one M-step. Doubling precision terminates
    # because the positive-real Pell orbit strictly increases.
    height = 2
    while True:
        modulus = p**height
        arithmetic_modulus = 24*modulus
        step = unit_power((2,1), M, arithmetic_modulus)
        def value(parameter):
            xp, _ = mul((x0,z0), unit_power(step,parameter,arithmetic_modulus), arithmetic_modulus)
            rs = (xp*xp+23) % arithmetic_modulus
            assert rs % 24 == 0
            return rs//24
        delta = (value(1)-c) % modulus
        if delta:
            depth = seed["valuation"](delta,p)
            if height > depth+missing:
                break
        height *= 2
    assert p**depth > 2*c
    local = 0
    for j in range(missing):
        cut = p**(depth+j)
        current = value(local)
        difference = (value(local+p**j)-current) % (p*cut)
        assert difference % cut == 0 and difference // cut % p
        digit = (p-1-current//cut) * pow(difference//cut,-1,p) % p
        local += p**j*digit
        assert (value(local)//cut) % p == p-1
    q = p**missing
    if q > 1:
        target += period * ((local-target)*pow(period,-1,q) % q)
        period *= q
    records[p] = (depth,missing)
target += period
# Check all local supplies again independently at the combined index, using
# the full exponent, including the large common multiplier.
for p,(depth,extra) in records.items():
    k = depth+extra
    mod = p**k
    for s in [target, target+period]:
        xp, _ = mul((x0,z0),unit_power((2,1),M*s,24*mod),24*mod)
        n = ((xp*xp+23) % (24*mod))//24
        assert n % p**depth == c
        for j in range(19):
            assert seed["valuation"](n-j,p) == seed["valuation"](c-j,p)
        supply = sum(2*(n % p**a) >= p**a for a in range(1,k+1))
        assert supply >= 2*factors[p]
print("Fixed primes:",len(records),"original rows:",len(seed["REFERENCE_FACTORS"]))
print("Pell time M*s; bit lengths of M, s, period in s:",M.bit_length(),target.bit_length(),period.bit_length())
print("Additional high carries and affected primes:",sum(e for _,e in records.values()),sum(e>0 for _,e in records.values()))
print("Old obstructing prime depth and additional cuts:",records[7789946459403533897])
print("Three protected positions:",[1,8,18],"all original split positions:",[j for j,_ in roots])
