"""Exact arithmetic for the explicit conductor 105 and the multirow residue construction."""
from math import gcd, prod
from sympy import Poly, Symbol, cyclotomic_poly, divisors, totient

X = Symbol("X")


def cyclotomic(order):
    return Poly(cyclotomic_poly(order, X), X, domain="ZZ")


def crt(left, modulus_left, right, modulus_right):
    multiplier = (right-left)*pow(modulus_left, -1, modulus_right) % modulus_right
    return left+multiplier*modulus_left


def conductor_example():
    G = 105
    first, second = G, G//3
    factors = {int(e): cyclotomic(2*e) for e in divisors(G)}
    dividend = Poly(X**G+1, X, domain="ZZ")
    assert prod(factors.values()) == dividend
    cuts = {}
    for e, factor in factors.items():
        j = G//factor.degree()
        quo, rem = divmod(dividend, factor**j)
        assert quo.LC() == 1 and quo.degree() <= G-2*int(totient(G))
        assert quo*factor**j + rem == dividend and rem.degree() < j*factor.degree()
        cuts[e,j] = (quo, rem)
        if e != first:
            low = j-1
            lowquo, lowrem = divmod(dividend, factor**low)
            required_degree = int(totient(first if e==second else second))
            assert low >= 2 and lowquo.degree() < required_degree
            cuts[e,low] = (lowquo,lowrem)
    bound = 3
    z2 = 2*G
    while True:
        m2 = int(factors[second].eval(z2))
        if all(0 < 8*bound**j*int(quo.eval(z2)) < m2 for (e,j), (quo,_) in cuts.items() if e != second):
            break
        z2 *= 2
    z1 = 2*G*m2
    while True:
        m1 = int(factors[first].eval(z1))
        if all(0 < 8*(bound*m2)**j*int(quo.eval(z1)) < m1 for (e,j), (quo,_) in cuts.items()):
            break
        z1 *= m2
    assert m1 % m2 == 1 and gcd(m1*m2, 2*G) == 1
    M = m1*m2
    coefficient = (-m1-m2) % M
    z = crt(z1%m1, m1, z2%m2, m2)
    assert (pow(z,G,M)+1) % M == 0
    for (e,j), (quo,rem) in cuts.items():
        factor = factors[e]
        allocated = m1 if e==first else m2 if e==second else 1
        assert int(factor.eval(z)) % allocated == 0
        for cofactor in range(1, bound+1):
            phase = (coefficient*pow(allocated*cofactor,j,M)*int(quo.eval(z))) % M
            assert 4*phase > 3*M
            # Actual rational N / (Phi(z)/(allocated*cofactor))**j.
            # This check makes sense even when the latter base is not prime.
            zz = z+M*10
            numerator = coefficient*(zz**G+1)*(allocated*cofactor)**j
            denominator = M*int(factor.eval(zz))**j
            if 2*(numerator % denominator) <= denominator:
                # The bound on the rational error is explicit and decreases
                # like 1/zz; this also handles the small margins near 1.
                C = sum(abs(int(v)) for v in rem.all_coeffs())
                height = max(zz, 4*M*coefficient*(allocated*cofactor)**j*2**j*(C+1))
                zz = z+M*((height-z)//M+1)
                numerator = coefficient*(zz**G+1)*(allocated*cofactor)**j
                denominator = M*int(factor.eval(zz))**j
                assert 2*(numerator % denominator)>denominator
    print("G=105, bounded cofactor 1,2,3")
    print("orders e, max Kummer level, quotient degree:",
          [(e,j,q.degree()) for (e,j),(q,_) in cuts.items()])
    print("chosen sample z2 =",z2,"modulus bit lengths =",m1.bit_length(),m2.bit_length())
    print(f"{bound*len(cuts)} exact denominator phases and rational carry tests passed")


def simultaneous_local_maps():
    # Small disjoint-conductor CRT model for the common allocations. These
    # short examples test the local maps, not the large-conductor degree bounds.
    for gs in [(3,5),(15,7),(3,5,7)]:
        D = prod(gs)
        ps = [min(int(p) for p in divisors(g) if p>1) for g in gs]
        F = D//prod(ps)
        z2 = 2*D
        m2 = int(cyclotomic(2*F).eval(z2))
        z1 = 2*D*m2
        m1 = int(cyclotomic(2*D).eval(z1))
        M=m1*m2
        assert gcd(M,2*D)==1 and m1 % m2 == 1
        eweights = [(D//g)*pow(D//g,-1,g) for g in gs]
        K = (sum(eweights)-1)//D
        c = (-m1-m2)%M + M*len(gs)
        bs = [c-i*M for i in range(len(gs))]
        aa = [prod(b**((u-int(i==h))//g) for h,(u,b) in enumerate(zip(eweights,bs)))
              for i,g in enumerate(gs)]
        a = prod(b**u for b,u in zip(bs,eweights))
        assert all(a == b*v**g for b,v,g in zip(bs,aa,gs))
        x0=crt(z1%m1,m1,z2%m2,m2)
        t=x0*pow(c,-K,M)%M
        assert (a*pow(t,D,M)+c)%M==0
        for g,p,v in zip(gs,ps,aa):
            shift_power = D//g
            z = v*pow(t,shift_power,M)%M
            assert z==pow(x0,shift_power,M)
            for m,owner in [(m1,g),(m2,g//p)]:
                for e in divisors(g):
                    value=int(cyclotomic(2*e).eval(z)) % m
                    assert (value==0 if e==owner else gcd(value,m)==1)
    print("Common two-denominator CRT ownership and exponent maps passed for 2, 2 and 3 rows")


if __name__ == "__main__":
    conductor_example()
    simultaneous_local_maps()
