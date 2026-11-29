"""Replay the cut counts, root types, regularity, ordinary margins and seed lifts."""
from collections import Counter
from fractions import Fraction as F
from math import factorial, gcd, isqrt
from pathlib import Path
from runpy import run_path
from sympy import Poly, diff, factor_list, rem, symbols

HERE=Path(__file__).resolve().parent
g=run_path(str(HERE.parent/"four-fixed-rows"/"check_four.py"))
SEED,PRIMES,ROWS=g["SEED"],g["PRIMES"],g["ROWS"]
ordinary=run_path(str(HERE.parent/"prescribed-pair"/"budget.py"))
S,ln,D=ordinary["tail"],ordinary["ln"],ordinary["D"]
t=symbols("t")
CASES=[(12,229,23,216,(4,5,8,15,18),F(13,20)), (28,1157,59,1176,(4,5,10,15,18),F(18,25))]
def vp(n,p):
    assert n
    v=0
    while n%p==0:n//=p;v+=1
    return v

def seed_class(N,derivative,K,C,v,p):
    modulus=24*K*K
    if modulus%p and p>43:
        outer=24*SEED-71
        assert outer%p and (C*C-K*K*outer)%p
        if pow(outer,(p-1)//2,p)!=1:return None
        r=g["root_mod_prime"](outer,p)
        for a in (r,-r):
            c=(C+K*a)%p
            if pow(c,(p-1)//2,p)==1:
                z=(g["root_mod_prime"](c,p)-v)*pow(modulus,-1,p)%p
                assert (N(z)-SEED)%p==0 and derivative(z)%p
                return z
        return None
    frontier=[0];precision=1
    while frontier:
        new=[]
        for z in frontier:
            if N(z)==SEED:return z
            if derivative(z)!=0 and vp(N(z)-SEED,p)>2*vp(derivative(z),p):return z
            for h in range(p):
                n=z+h*precision
                if (N(n)-SEED)%(precision*p)==0:new.append(n)
        frontier=new;precision*=p
        assert precision<p**20
    return None

def main():
    for K,C,v,reduced,J,B in CASES:
        modulus=24*K*K
        def N(z):
            u=v+modulus*z
            return ((u*u-C)**2+71*K*K)//modulus
        def derivative(z):
            u=v+modulus*z
            return 4*u*(u*u-C)
        numerator=(t*t-C)**2+71*K*K
        assert numerator.subs(t,v)%modulus==0
        roots=[];quadratics=[];rest=Counter()
        for j in range(19):
            _,factors=factor_list(numerator-modulus*j,t)
            for h,e in factors:
                degree=Poly(h,t).degree()
                assert e==1
                coefs=[rem(diff(numerator,t,i)/factorial(i),h,t) for i in range(1,5)]
                assert all(coefs)
                if degree>1:
                    assert {1,3}<=set(i for i in range(1,4) if t in coefs[i-1].free_symbols)
                if degree==4:assert t in coefs[1].free_symbols
                if j not in J:rest[degree]+=1;continue
                if degree==1:roots.append(-int(h.subs(t,0)))
                else:
                    assert degree==2 and Poly(h,t).nth(1)==0
                    c=-int(h.subs(t,0));a=(c-C)//K;assert c==C+K*a and a*a==24*j-71
                    x=(v*v-C)//K
                    assert all(2*((x-a)*p)**2%48>24 or
                               (2*((x-a)*p)**2%48==24 and a>0) or
                               (2*((x-a)*p)**2%48==0 and a<0)
                               for p in range(1,24) if gcd(p,24)==1)
                    quadratics.append(c)
        assert rest.get(1,0)==0
        units=[z for z in range(reduced) if gcd(z,reduced)==1]
        totals=[0,0,0]
        for a in roots:
            acc=0;miss=set(units)
            for h,c in enumerate([4*a*(a*a-C),6*a*a-2*C,4*a],1):
                acc+=c*(v-a)**h
                assert reduced%(modulus//gcd(modulus,acc))==0
                miss={z for z in miss if not (2*(r:=(-acc*pow(z,h+1,modulus))%modulus)>modulus or
                      (2*r==modulus and c>0) or (r==0 and c<0))}
                totals[h-1]+=len(miss)
        S0=S(F(1,4))
        weights=(ln(F(8,7))/32+ln(F(7,6))/16,ln(F(9,8))/4,ln(F(16,15))/2+ln(F(5,4)))
        quad=S0+ln(F(8,7))/64+ln(F(7,6))/32+ln(F(6,5))/8+ln(F(5,4))/4
        margin=1-S0*len(roots)-quad*len(quadratics)-sum(w*n for w,n in zip(weights,totals))/len(units)-D('1e-49')
        upto=S0+ln(F(8,7))/64+ln(min(B,F(2,3))/F(4,7))/32
        extra=0 if B<=F(2,3) else ln(B/F(2,3))*(D(rest[4])/16+D(rest[2])/8)
        joint=margin-upto*sum(rest.values())-extra-D('1e-49')
        assert margin>(D('.1448')if K==12 else D('.2498')) and joint>0
        matches=[];period=1
        for p in PRIMES:
            z=seed_class(N,derivative,K,C,v,p)
            if z is None:ref=N(0);z=0
            else:ref=SEED;matches.append(p)
            der=derivative(z)
            assert der
            r=vp(der,p)
            step=p**(r+1)
            assert (N(z)-ref)%(step*p**r)==0
            low=1
            while low<=max(2*ref,step*p**r,2*SEED):low*=p
            want=[vp(ref-j,p)for j in range(19)];demand=sum(want)
            prec=low*p**(2*demand+2);dest=ref+prec-low
            while step*p**r<prec:
                den=step*p**r
                assert (dest-N(z))%den==0
                z+=step*((dest-N(z))//den*pow(derivative(z)//p**r,-1,p)%p)
                step*=p
            assert (N(z)-dest)%prec==0
            assert [vp((N(z)-j)%prec,p)for j in range(19)]==want
            if ref==SEED:assert want==[row.get(p,0)for row in ROWS]
            supply=0;power=p
            while power<=prec:supply+=2*(dest%power)>=power;power*=p
            assert supply>=2*demand
            period*=step
        print("K",K,"q branches",quadratics,"linear",sorted(roots),"other irreducibles",rest,
              "signed bad counts",totals,"units",len(units),"5-row ordinary",f"{margin:.9f}",
              "all-row cutoff",B/4,"joint ordinary",f"{joint:.9f}","retained profiles",len(matches),
              "incoming",len(set(matches)&set(ROWS[18])),"period bits",period.bit_length())
if __name__=="__main__":main()
