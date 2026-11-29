"""Exact arithmetic for the cubic compositions and three source-progressions."""
from collections import Counter
from dataclasses import dataclass
from fractions import Fraction
from functools import cache
from math import factorial, gcd, isqrt, lcm
from pathlib import Path
from runpy import run_path

import numpy as np
from sympy import Poly, Symbol, factorint, resultant

HERE = Path(__file__).resolve().parent
SEED = run_path(str(HERE.parent/'prescribed-pair'/'check_pair.py'))
LOG_BOUNDS = run_path(str(HERE.parent/'fixed-shift'/'check.py'))['log_bounds']
U = Symbol('u')
Y = Symbol('y')
F = Fraction


@dataclass(frozen=True)
class Family:
    name: str
    K: int
    C: int
    source: int
    d: int
    fixed_class: int
    row: int
    high: tuple
    xclass: int

    @property
    def A(self):
        return 6*(9*self.d-self.source**2)

    @property
    def B(self):
        return 27*self.d+self.source**2

    @property
    def M(self):
        return 24*self.K**2*self.A**4

    @property
    def numerator(self):
        g = U*(self.B-U*U)
        return Poly((g*g-self.C*self.A**2)**2+71*self.K**2*self.A**4,U)

    def output(self,y):
        u = self.fixed_class - self.M*y
        t,r = divmod(u*(self.B-u*u),self.A)
        assert r==0
        x,r = divmod(t*t-self.C,self.K)
        assert r==0 and x%24==self.xclass
        n,r = divmod(x*x+71,24)
        assert r==0
        return n

    def slope(self,y):
        u = self.fixed_class-self.M*y
        t = u*(self.B-u*u)//self.A
        x = (t*t-self.C)//self.K
        numerator = -self.M*t*x*(self.B-3*u*u)
        v,r = divmod(numerator,6*self.K*self.A)
        assert r==0
        return v

    def quadratics(self):
        d,s = self.d,self.source
        return tuple(Poly(x,U) for x in
                     (U*U-36*d,(U-s)**2-9*d,(U+s)**2-9*d,
                      (U+s)**2-(27*d-2*s*s),(U-s)**2-(27*d-2*s*s)))


OLD = Family('K28',28,1157,25,1185,167646204327581909191300,18,
             (3,4,5,10,15,18),11)
THREE = Family('row3',988,64997,253,65985,506,3,(3,4,5,10,15,18),23)
INCOMING = Family('row18',3382012920,67771517401,363359,3513271921,726718,18,
                  (3,4,8,10,15,18),19)
DELTA = F(1,2048)
KAPPA = F(249,1000)


def vp(n,p):
    assert n
    e=0
    while n%p==0:
        n//=p
        e+=1
    return e


def log_upper(x):
    assert x>=1
    powers=0
    while x>2:
        x/=2
        powers+=1
    return powers*LOG_BOUNDS(F(2))[1]+LOG_BOUNDS(x)[1]


def source_spec(f,p,depth):
    row=10 if f==OLD and p==7 else f.row
    if f!=OLD:
        assert f.output(0)==row
        derivative=f.slope(0)
        order=vp(derivative,p)
        q=p**(depth-order+1)
        y=0
    elif p not in (2,3,7):
        pa=p**vp(f.M,p) if f.M%p==0 else 1
        assert (f.fixed_class-50)%pa==0
        derivative=4*25*(625-1157)*(3*50**2-f.B)*f.M//(24*f.K**2*f.A)
        order=vp(derivative,p)
        q=p**(depth-order+1)
        y=(f.fixed_class-50)//pa*pow(f.M//pa,-1,q)%q
    else:
        order=vp(f.slope(0),p)
        q=p**(depth-order+1)
        y=0
        height=1
        while height<q:
            height=min(q,p if height==1 else height**2)
            norm=p**order
            assert (f.output(y)-row)%norm==f.slope(y)%norm==0
            y=(y-(f.output(y)-row)//norm*pow(f.slope(y)//norm,-1,height))%height
            assert (f.output(y)-row)%(norm*height)==0
    assert depth>2*order
    y=(y+p**(depth-order))%q
    assert vp(f.output(y)-row,p)==depth
    return row,q,y


def seed_replay(f):
    parameter,modulus=0,1
    prescribed={}
    for p in SEED['PRIMES']:
        depth=7*sum(row.get(p,0) for row in SEED['ROWS'])
        row,q,r=source_spec(f,p,depth)
        parameter+=modulus*((r-parameter)*pow(modulus,-1,q)%q)
        modulus*=q
        prescribed[p]=row,depth
    m=f.output(parameter)
    assert all(vp(m-j,p)==e for p,(j,e) in prescribed.items())
    return len(prescribed),modulus.bit_length()


def algebra(f):
    c,s=f.d,f.source
    fs=f.quadratics()
    g=Poly(U*(f.B-U*U),U)
    assert fs[0]*fs[1]*fs[2]==g*g-c*f.A**2
    assert fs[3]*fs[4]*Poly(U*U-4*s*s,U)==g*g-s*s*f.A**2
    assert int(g.eval(2*s))==s*f.A
    assert all(h.is_irreducible for h in fs)
    assert len(set(fs))==5
    for i,h in enumerate(fs):
        for j in range(i):
            assert resultant(h.as_expr(),fs[j].as_expr(),U)!=0
    for disc in (c,27*c-2*s*s):
        assert any(p>0 and e%2 and f.M%p for p,e in factorint(disc).items())
    n=f.numerator
    phase=Poly(n.as_expr().subs(U,f.fixed_class-f.M*Y),Y).exquo_ground(f.M)
    assert phase.eval(0)==f.output(0) and phase.nth(1)==f.slope(0)
    if f==OLD:
        assert [vp(int(h.eval(f.fixed_class)),2) for h in fs]==[2,4,5,4,5]
        assert (f.fixed_class+50)%3**5==0
        assert all(h.eval(-50)!=0 and h.eval(50)!=0 for h in fs)
        for p,j in [(2,18),(3,18),(7,10)]:
            e=vp(f.slope(0),p)
            assert (f.output(0)-j)%p**e==0
            assert all(phase.nth(j)%p**(e+1)==0 for j in range(2,13))
    else:
        assert f.output(0)==f.row
    # Every old p at the rational source; OLD substitutes its three local roots.
    rational_slope=-2*s*(s*s-f.C)*(f.B-12*s*s)*f.M//(12*f.K**2*f.A)
    for p,e in factorint(abs(rational_slope)).items():
        if f==OLD and p in (2,3,7): continue
        min_v=max(1,sum(19//p**j for j in range(1,8)))
        assert 7*min_v>2*e
    if f==OLD:
        for p in (2,3,7):
            assert 7*sum(19//p**j for j in range(1,8))>2*vp(f.slope(0),p)
    for j in f.high:
        a=isqrt(24*j-71)
        assert a*a==24*j-71
        for r in (-a,a):
            v=f.C+f.K*r
            if v in (c,s*s) or v>=0 and isqrt(v)**2==v: continue
            for unit in (1,5,7,11,13,17,19,23):
                w=((f.xclass-r)*unit)**2%24
                assert 2*w>24 or (2*w==24 and r>0) or (w==0 and r<0)
    return n


def low_cost(f,n):
    derivatives=[n.diff((U,j)).exquo_ground(factorial(j)) for j in range(1,13)]
    kinds=Counter()
    for i in range(19):
        for h,e in (n-f.M*i).factor_list()[1]:
            assert e==1
            rem=[g.rem(h) for g in derivatives]
            assert all(not g.is_zero for g in rem)
            available=tuple(j for j,g in enumerate(rem,1) if g.degree()>0)
            kinds[h.degree(),available]+=1
    cuts=sorted({F(1,16),F(1)}|{F(j,j+1) for j in range(1,13)}
                |{F(12,k) for k in range(12,193)})
    total=F(1,2**160)
    assert sum(kinds.values())*F(1,2**189)<total
    for lo,hi in zip(cuts,cuts[1:]):
        beta=(lo+hi)/2
        weight=F(0)
        for (_,available),count in kinds.items():
            active=sum(beta<F(j,j+1) or j in available for j in range(1,13))
            active+=max(0,int(12/beta-1)-12)
            weight+=F(count,2**active)
        total+=weight*log_upper(hi/lo)
    degrees=Counter()
    for (deg,_),num in kinds.items():
        degrees[deg]+=num
    return total,dict(sorted(degrees.items()))


@cache
def units(n):
    a=np.arange(n,dtype=np.int64)
    return a[np.gcd(a,n)==1]


@cache
def miss(tests):
    small,large=[],[]
    period=1
    for test in tests:
        n=test[1]
        if lcm(period,n)<=2000000:
            small.append(test)
            period=lcm(period,n)
        else:
            large.append(test)
    v=units(period)
    keep=np.ones(len(v),dtype=bool)
    for j,n,c,positive in small:
        h=np.ones(len(v),dtype=np.int64)
        for _ in range(j):
            h=h*v%n
        x=c*h%n
        keep&=(2*x<=n)&((2*x!=n) | (not positive))&((x!=0) | positive)
    upper=F(int(np.count_nonzero(keep)),len(v))
    for j,n,_,_ in large:
        lifts=[]
        for q,e in factorint(n).items():
            if j%q==0: continue
            base=lcm(period,n//q**e,q)
            fresh=n//gcd(n,base)
            if fresh>1: lifts.append((fresh,base))
        if not lifts: continue
        fresh,base=max(lifts)
        upper*=F(fresh+1,2*fresh)
        period=lcm(base,n)
    return upper


def far_cost(f,n,h):
    levels=[]
    for j in range(2,13):
        q,r=n.div(h**j)
        coeff=int(q.eval(f.fixed_class))*pow(int(h.eval(f.fixed_class)),j,f.M)%f.M
        g=gcd(coeff,f.M)
        pos=int(r.LC())*(-1)**int(r.degree())>0
        levels.append((j,2*j-r.degree(),f.M//g,coeff//g,pos))
    cuts=sorted({1+DELTA,F(2)}|{2-F(s,j) for j,s,*_ in levels
                                if 1+DELTA<2-F(s,j)<2})
    cost=F(0)
    for lo,hi in zip(cuts,cuts[1:]):
        beta=(lo+hi)/2
        active=sum(j*(2-beta)>s for j,s,*_ in levels)
        stable=tuple((j,q,c,sg) for j,s,q,c,sg in levels if j*(2-beta)<s)
        cost+=2*miss(stable)*log_upper((hi-1)/(lo-1))/2**active
    return cost


def main():
    assert KAPPA+3*(1+DELTA)/4<1
    r=F(-168,437)
    assert 4*r*(1-r)*(8*r-14)/(14-8*r*r)**2==F(6764025840,30569375281)
    for family,bound in [(OLD,'.513'),(THREE,'.262'),(INCOMING,'.332')]:
        n=algebra(family)
        low,degrees=low_cost(family,n)
        far=[far_cost(family,n,h) for h in family.quadratics()]
        margin=1-low-sum(far)-10*DELTA/KAPPA
        print(family.name,'degrees',degrees,'input',seed_replay(family),
              'individual far bounds',[round(float(x),9) for x in far],
              'margin',float(margin))
        assert margin>F(bound)

if __name__=='__main__':
    main()
