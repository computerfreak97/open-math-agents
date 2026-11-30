"""Finite checks of exact cyclotomic conjugate separation and the Fourier rank argument."""
from itertools import product
from sympy import Poly, Symbol, cyclotomic_poly, divisors, isprime, primitive_root

X = Symbol("X")


def poly(expression):
    return Poly(expression, X, domain="ZZ")


def quotients(G, label, levels):
    numerator = poly(X**G+1)
    divisor = poly(cyclotomic_poly(2*label,X))
    data = {j: numerator.div(divisor**j)[0] for j in levels}
    assert all(f.degree()>0 for f in data.values())
    return data


def separated_orders(G, label, polys):
    changes = [f - f.compose(poly(-X**2)) for f in polys.values()]
    return [int(e) for e in divisors(G) if e != label and
            all(not c.rem(poly(cyclotomic_poly(2*e,X))).is_zero for c in changes)]


def residues(prime, owner, polys, conjugated):
    gen = int(primitive_root(prime))
    z = pow(gen,(prime-1)//(2*owner),prime)
    if conjugated:
        z = -z*z%prime
    return [int(f.eval(z))%prime for f in polys.values()]


def verify():
    top = quotients(105,105,[2])
    proper = separated_orders(105,105,top)
    assert proper
    print("G=105, top label, all separating proper orders:", proper)
    # A larger relative exponent at manageable degree supplies three levels.
    # Here 105 is a factor label of X**315+1, rather than its top label.
    levels = [6,5,4]
    sample = quotients(315,105,levels)
    options = separated_orders(315,105,sample)
    assert options
    owner = next(e for e in options if e>5)
    stride = 630
    q = 1
    rows = []
    for s in range(3):
        while True:
            q += stride
            if not isprime(q):
                continue
            baseline = residues(q, owner, sample, False)
            switched = residues(q, owner, sample, True)
            if all(a!=b for a,b in zip(baseline, switched)):
                break
        rows.append((q,[switched if s == i+1 else baseline for i in range(2)]))
    checked=0
    for freq in product((-1,0,1),repeat=2*len(levels)):
        if not any(freq):
            continue
        assert any(any(sum(freq[len(levels)*i+k]*coeff[i][k] for i in range(2))%q
                       for k in range(len(levels))) for q,coeff in rows)
        checked+=1
    print("X^315+1, label 105, exact proper orders separating exponents 6,5,4:",options)
    print("chosen order =",owner,"split primes =",[q for q,_ in rows])
    print("nonconstant finite-field Fourier combinations:",checked)


if __name__=="__main__":
    verify()
