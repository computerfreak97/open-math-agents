"""Check the reflected congruences and irreducible residuals for F(X)=X^2+2."""

import sympy as sp

u = sp.Symbol("u")
J = 4
offsets = (0, 1)


def poly(expr):
    return sp.Poly(expr, u, domain=sp.QQ)


def lifted_inverse(row):
    label = poly(u**2 + 2 - row)
    modulus = label**J
    root = poly(u)
    target = poly(2 * row - u**2 - 2)
    for _ in range(J.bit_length()):
        error = (root**2 + poly(2) - target).rem(modulus)
        derivative_inverse = (2 * root).invert(modulus)
        root = (root - error * derivative_inverse).rem(modulus)
    assert (root**2 + poly(2) - target).rem(modulus).is_zero
    assert (root - poly(u)).rem(label).is_zero
    return label, root


conditions = [lifted_inverse(i) for i in offsets]
moduli = [f**J for f, _ in conditions]
product = moduli[0] * moduli[1]
base = poly(0)
for modulus, (_, root) in zip(moduli, conditions):
    complement = product.exquo(modulus)
    base += root * complement * complement.invert(modulus)
base = base.rem(product)
base -= product * (base.eval(0) / product.eval(0))
transform = base + poly(u) * product
assert transform.eval(0) == 0
endpoint = transform**2 + poly(2)

for row, (label, _) in zip(offsets, conditions):
    assert (endpoint - poly(2 * row - u**2 - 2)).rem(label**J).is_zero
    residual = (endpoint - poly(row)).exquo(label)
    assert sp.gcd(label, residual).degree() == 0
    assert residual.is_irreducible
    print(f"row {row}: marker degree {label.degree()}, "
          f"irreducible residual degree {residual.degree()}")

print(f"transform degree {transform.degree()}, endpoint degree {endpoint.degree()}")
scale, _ = transform.clear_denoms()
original = int(scale)
new_parameter = int(transform.eval(original))
new = new_parameter**2 + 2
old = original**2 + 2
assert new_parameter > 0
hits = 0
for row in offsets:
    for p, v in sp.factorint(old - row).items():
        if p == 2 or p**((J - 1) * v) <= 2 * (old - 2 * row):
            continue
        assert (new - row) % p**v == 0 and (new - row) % p**(v + 1) != 0
        for power in range((J - 1) * v + 1, J * v + 1):
            base = p**power
            assert 2 * (new % base) >= base
        hits += 1
assert hits > 0
print(f"integral sample u={original}: {hits} moving primes meet the size test")
