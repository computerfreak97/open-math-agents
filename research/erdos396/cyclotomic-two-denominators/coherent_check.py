"""Translated-power coefficient minor and simultaneous exact paid polynomial divisors."""
from math import prod, gcd
from sympy import Matrix, Poly, Symbol, cyclotomic_poly, factorint

Y = Symbol("Y")


def jets():
    # All six functions have degree >=6. Identical raw polynomials on distinct
    # labels show that the shifts themselves can be essential.
    F=Y**3-Y+1
    exponents=((2,3),(2,3),(2,4))
    coefficients=[]
    for c,levels in zip([0,3,11],exponents):
        for l in levels:
            f=Poly(F.subs(Y,Y+c)**l,Y)
            coefficients.append([int(f.nth(j)) for j in range(1,7)])
    determinant=int(Matrix(coefficients).det())
    assert determinant and determinant%101 and determinant%1009
    print("6 by 6 translated coefficient determinant:",determinant)
    print("ranks modulo 101 and 1009: 6, 6")


def combine(a,m,b,n):
    return a + m*((b-a)*pow(m,-1,n)%n), m*n


def planted():
    labels=(1,3,5,15)
    factors=[Poly(cyclotomic_poly(2*e,Y),Y) for e in labels]
    n=0
    while True:
        n+=1
        roots=[30*(n+i) for i in range(4)]
        values=[int(f.eval(u)) for f,u in zip(factors,roots)]
        if all(gcd(h,30*prod(values[:i]))==1 for i,h in enumerate(values)):
            break
    t,stride=0,1
    exact=[]
    for u,h in zip(roots,values):
        for p,a in factorint(h).items():
            p,a=int(p),int(a)
            mod=p**a
            v=u%mod
            for _ in range(a,3*a):
                target=-p**a
                nxt=p*mod
                error=(target-pow(v,15,nxt)-1)%nxt
                assert error%mod==0
                slope=15*pow(v,14,p)%p
                v+=mod*((error//mod)*pow(slope,-1,p)%p)
                mod=nxt
            t,stride=combine(t,stride,v,mod)
            exact.append((p,a))
    N=t**15+1
    assert all(int(f.eval(t))%h==0 for f,h in zip(factors,values))
    for p,a in exact:
        assert N%p**a==0 and N%p**(a+1)!=0
        assert all(2*(N%p**k)>=p**k for k in range(a+1,3*a+1))
    print("four simultaneous attained cofactors:",values)
    print("distinct fully paid prime bases, actual double-demand cuts:",len(exact),sum(2*a for _,a in exact))
    print("CRT parameter bits:",t.bit_length())


if __name__=="__main__":
    jets()
    planted()
