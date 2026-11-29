"""Build a class where the entire input product is retained exactly in nine rows."""
from fractions import Fraction as Q
from math import prod
from sympy import factorint
from sympy.ntheory.modular import crt
from valuation import D,f,P,val,wp
sites=sorted({f(i) for i in range(19)})
def run():
    bad={}
    for i in range(19):
        df=Q(sum(h*c*i**(h-1) for h,c in enumerate(P) if h),D)
        deriv=prod(f(i)-j for j in sites if f(i)!=j)
        value=df*deriv/wp(i)
        for p in factorint(abs(value.numerator)):
            if D%p:
                bad.setdefault(p,set()).add(i%p)
    mods=[]
    residues=[]
    for p,n in [(2,512),(3,5669),(5,24),(7,20)]:
        a=[val(n-i,p) for i in range(19)]
        b=[val(f(n)-j,p) for j in sites]
        assert sum(a)==sum(b)
        depth=max(max(a),val(D,p)+max(b))+1
        mods.append(p**max(depth,val(D,p)));residues.append(n)
    for p,s in sorted(bad.items()):
        assert len(s)<p
        mods.append(p);residues.append(next(a for a in range(p) if a not in s))
    c,m=map(int,crt(mods,residues))
    print("exact-input progression",c,m,"denominator residue",c%D,"old exceptional primes",sorted(bad))
    return c,m
if __name__=='__main__':run()
