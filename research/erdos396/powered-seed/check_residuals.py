"""Compare the predicted lacunary cyclotomic packets to exact rational factors."""
from functools import reduce
from math import gcd
from sympy import Poly, cyclotomic_poly, divisors, symbols, totient

x=symbols("x")


def run():
    cases=0
    packets=0
    for c,width,counts in [(9,2,(4,3)),(13,2,(7,6)),(8,3,(3,4,6))]:
        b=Poly(x*x+c,x)
        fs=[b-i for i in range(width)]
        for m in (7,10,15,18,30,31):
            for i,fi in enumerate(fs):
                exps=[e-(i==j) for j,e in enumerate(counts)]
                h=reduce(gcd, exps,m)
                odd=h
                while odd%2==0:
                    odd//=2
                z=Poly(x**(m//h),x)
                for f,e in zip(fs,exps):
                    z*=f**(e//h)
                fac=[]
                for v in divisors(odd):
                    conductor=2*(h//odd)*v
                    q=Poly(cyclotomic_poly(conductor,x),x).compose(z)
                    assert q.degree()==int(totient(conductor))*z.degree()
                    fac.append(q)
                full=1+z**h
                factors=full.factor_list()[1]
                assert len(factors)==len(fac)
                assert set(factors)=={(q,1) for q in fac}
                packets+=len(fac)
                cases+=1
    print(f"{cases} exact residual factorizations, {packets} irreducible cyclotomic packets")


if __name__ == "__main__":
    run()
