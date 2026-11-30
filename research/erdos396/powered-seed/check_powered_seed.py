"""Check a two-row specialization of the simultaneous cyclotomic and differential identities."""
from sympy import Poly, primerange, symbols

x = symbols("x")


def run():
    b = Poly(x*x+31,x)
    factors = (b,b-1)
    powers = (10,6)
    q = (3,5)
    s = factors[0]**10 * factors[1]**6
    d0 = s.degree()
    tested_rows = tested_remainders = tested_gaps = 0
    for m in (30,45):
        p = b + Poly(x**m,x)*s
        degree = p.degree()
        assert (Poly(x,x)*s*(p-b).diff()-(m*s+Poly(x,x)*s.diff())*(p-b)).is_zero
        for i,f in enumerate(factors):
            z = Poly(x**(m//q[i]),x)
            for j,g in enumerate(factors):
                z *= g**((powers[j]-(i==j))//q[i])
            assert p-i == f*(1+z**q[i])
            assert (p-i).gcd((p-i).diff()).degree() == 0
            for k in range(powers[i]+1,degree//2+1):
                r=(p.rem(f**k)).degree()
                assert 2*(k-1)-d0 <= r < 2*k
                tested_remainders += 1
            tested_rows += 1
        for prime in list(primerange(2*degree+1,2*degree+50))[:2]:
            for t in range(1,prime):
                vals = (p-b).shift(t).all_coeffs()[::-1]
                residues=[int(z)%prime for z in vals]
                start=next(k for k,z in enumerate(residues) if z)
                for k in range(start,degree-d0):
                    assert any(residues[k:k+d0+1])
                    tested_gaps += 1
    print(f"{tested_rows} exact smooth factorizations and squarefreeness tests, "
          f"{tested_remainders} cofactor remainder degrees, {tested_gaps} Taylor blocks")


if __name__ == "__main__":
    run()
