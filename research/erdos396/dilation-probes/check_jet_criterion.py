"""Check the descending derivative criterion, including examples at every depth."""
from math import factorial
from sympy import Poly, QQ, Rational, binomial, integrate, symbols

x = symbols('x')

def poly(expr):
    return Poly(expr, x, domain=QQ)

def hensel_jet(d, k):
    g = (x*x-d)/d
    return poly(x*sum(binomial(Rational(-1,2),i)*g**i for i in range(k+1)))

def first_lift(P, d, h):
    G = poly(x*x-d)
    lift = None
    for m in range(h,0,-1):
        k = h-m
        L = P.diff((x,m)).quo_ground(factorial(m))
        remainder = L.rem(G**(k+1))
        if remainder.degree() <= k:
            continue
        H = hensel_jet(d,k)
        b = remainder.nth(2*k+1)/H.LC()
        assert b != 0 and (remainder - H.mul_ground(b)).degree() <= k
        lift = k+1
        break
    assert (lift is not None) == (P.diff().rem(G**h).degree() >= h)
    return lift

checks = 0
for d in (-7,5):
    G = poly(x*x-d)
    for degree in range(1,13):
        seeds = [x**degree, (x*x-d)**degree, (x*x-d)**degree*(x+1),
                 sum((i*i+1)*x**i for i in range(degree+1))]
        for seed in seeds:
            P = poly(seed)
            for h in range(1,min(8,P.degree())+1):
                first_lift(P,d,h)
                checks += 1
    for h in range(2,8):
        primitive = poly(integrate(x**(h-1)+hensel_jet(d,h-1).as_expr(),x))
        P = primitive-primitive.rem(G)
        assert P.rem(G).is_zero and first_lift(P,d,h)==h
        checks += 1

P = poly(6*x**6-150*x**4+800*x**3+2250*x*x-4000*x-8250)
G = poly(x*x-5)
assert P.rem(G).is_zero and P.diff().gcd(G).degree()==0
assert first_lift(P,5,3)==3
print('Exact derivative tests:',checks)
print('Third-lift example remainders L3, L2, L1:',
      [P.diff((x,i)).quo_ground(factorial(i)).rem(G).as_expr() for i in (3,2,1)])
