"""Replay the signed tables, cofactor margins and all input valuations."""

from decimal import Decimal, localcontext
from fractions import Fraction
from math import gcd
from pathlib import Path
from runpy import run_path
import sys

from sympy import Poly, Symbol

here = Path(__file__).resolve().parent
sys.path.insert(0, str(here.parent / 'nested-seven'))
import check_seven as octic

seed = run_path(str(here.parent / 'prescribed-pair' / 'check_pair.py'))


def valuation(n, p):
    assert n
    e = 0
    while n % p == 0:
        n //= p
        e += 1
    return e


def numerator(z):
    return ((z*z-133)**2-1232)**2 + 71*4096


def numerator_derivative(z):
    return 8*z*(z*z-133)*((z*z-133)**2-1232)


def normalized_root(poly, deriv, j, p, s, target):
    # (poly−j)/p^s is integral with unit linear term on the entire ball.
    k, value = 1, 0
    while k < target:
        k = min(target, p if k == 1 else k*k)
        assert (poly(value)-j) % p**s == 0
        value = (value - (poly(value)-j)//p**s * pow(deriv(value)//p**s, -1, k)) % k
        assert (poly(value)-j) % (k*p**s) == 0
    return value


def shifted_class(poly, deriv, p, E, j, value, s):
    assert E > 2*s
    mod = p**(E-s+1)
    value = (value + p**(E-s)) % mod
    assert valuation(deriv(value), p) == s and valuation(poly(value)-j, p) == E
    return j, mod, value


def seven(v):
    D = octic.M
    def poly(y):
        return numerator(v+D*y)//D
    def deriv(y):
        return numerator_derivative(v+D*y)

    y = Symbol('y')
    polynomial = Poly((( (v+D*y)**2-133)**2-1232)**2+71*4096, y).exquo_ground(D)
    assert poly(0)%2048 == 18 and valuation(deriv(0), 2) == 11
    assert all(int(polynomial.nth(k))%4096 == 0 for k in range(2,9))
    assert valuation(numerator(3)-4*D, 3) == 3
    assert valuation(numerator_derivative(3), 3) == 1

    def local(p, E):
        if p == 2:
            j, s = 18, 11
            value = normalized_root(poly, deriv, j, p, s, p**(E-s+1))
        elif p == 3:
            j, s = 4, 1
            # z=3+9k starts in the simple normalized Hensel ball.
            f = lambda k: numerator(3+9*k)
            df = lambda k: 9*numerator_derivative(3+9*k)
            k = normalized_root(f, df, j*D, p, 3, p**(E+2))
            z = 3+9*k
            mod = p**(E-s+1)
            value = ((z-v)//3)*pow(D//3, -1, mod)%mod
        else:
            z, j = (13,3) if p == 5 else (11,15)
            assert numerator(z)==j*D and (j-10)%p
            s = valuation(numerator_derivative(z),p)
            mod = p**(E-s+1)
            value = (z-v)*pow(D,-1,mod)%mod
        return shifted_class(poly,deriv,p,E,j,value,s)
    return poly,local


def six():
    D, v = 18816, 4490
    g = lambda z: 84*z*z+149*z+25
    def poly(y):
        z = v+D*y
        return ((g(z)**2-1157)**2+71*28**2)//D
    def deriv(y):
        z = v+D*y
        return 4*g(z)*(g(z)**2-1157)*(168*z+149)
    assert g(v)%D==59 and gcd(168*v+149,D)==1
    z = Symbol('z')
    assert Poly(g(z)**2-1185-(28*z*z+31*z-2)*(252*z*z+615*z+280),z).is_zero
    for j in range(19):
        assert Poly((g(z)**2-1157)**2+71*28**2-D*j,z).is_sqf
    def local(p,E):
        j=10 if p==7 else 18
        if D%p:
            s=valuation(4*25*(625-1157)*149,p)
            mod=p**(E-s+1)
            value=(-v)*pow(D,-1,mod)%mod
        else:
            s=valuation(deriv(0),p)
            value=normalized_root(poly,deriv,j,p,s,p**(E-s+1))
        return shifted_class(poly,deriv,p,E,j,value,s)
    return poly,local


def replay(poly, local):
    modulus, parameter, assigned = 1, 0, {}
    for p in seed['PRIMES']:
        E=5*sum(row.get(p,0) for row in seed['ROWS'])
        j,mod,residue=local(p,E)
        parameter+=modulus*((residue-parameter)*pow(modulus,-1,mod)%mod)
        modulus*=mod
        assigned[p]=(j,E)
    output=poly(parameter)
    assert all(valuation(output-j,p)==E for p,(j,E) in assigned.items())
    return modulus.bit_length(),len(assigned)


def check_tables():
    for v,prior in [(20421,69),(77883,123)]:
        assert octic.high_seven(v)==octic.high_seven(prior)
        for r in (-13,-11,11,13):
            assert octic.signed(v,r)==octic.signed(prior,r)
        if prior==123:
            assert octic.phases(v)==octic.phases(prior)
        print('seven-source',v,replay(*seven(v)))
    print('six-source',replay(*six()))
    with localcontext() as ctx:
        ctx.prec=60
        far=octic.far(77883,Fraction(251,250))
        transition=Decimal(4)*Decimal(200)/(Decimal(250)*49)
        assert far<Decimal('.875585')
        for B,bound in [(Fraction(4,5),'.02138'),(Fraction(17,20),'.008355')]:
            margin=1-far-transition-octic.low(77883,B,True)
            assert margin>Decimal(bound)
            print('uniform margin',B,str(margin)[:17])
        assert octic.low(20421,Fraction(1),False)<Decimal('.144108')
        print('seven-upper low margin',str(1-octic.low(20421,Fraction(1),False))[:17])
        # Log bounds are independently regenerated with rational interval arithmetic.
        lb=run_path(str(here.parent/'fixed-shift'/'check.py'))['log_bounds']
        old=octic.logq
        for side in [0,1]:
            def riglog(x):
                r=Fraction(x)
                assert r >= 1
                k=0
                while r>2:
                    r/=2
                    k+=1
                a=k*lb(Fraction(2))[side]+lb(r)[side]
                return Decimal(a.numerator)/Decimal(a.denominator)
            octic.logq=riglog
            f=octic.far(77883,Fraction(251,250))
            assert abs(f-far)<Decimal('1e-7')
            for B,bound in [(Fraction(4,5),'.02138'),(Fraction(17,20),'.008355')]:
                assert 1-f-transition-octic.low(77883,B,True)>Decimal(bound)
        octic.logq=old

if __name__=='__main__':
    check_tables()
