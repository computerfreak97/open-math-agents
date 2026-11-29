"""Replay the algebra, rational prime classes, first moments and margins."""
from collections import Counter
from decimal import Decimal as D, getcontext
from fractions import Fraction as F
from functools import cache
from math import factorial, gcd, lcm, isqrt
from sympy import Poly, symbols

getcontext().prec=64
z=symbols("z")
M=98304
P=Poly(((z*z-133)**2-1232)**2+71*4096,z)
J=(3,4,5,8,10,15,18)
FACT=[(P-i*M).factor_list()[1] for i in range(19)]
L=[P.diff((z,j)).exquo_ground(factorial(j)) for j in range(1,9)]
UNITS24=[u for u in range(24) if gcd(u,24)==1]


def logq(x):
    return (D(x.numerator)/D(x.denominator)).ln()


def passed(residue,modulus,sign):
    return 2*residue>modulus or (2*residue==modulus and sign>0) or (residue==0 and sign<0)


@cache
def unit_miss(tests):
    denom=lcm(*(M//gcd(M,c) for _,c,sg in tests))
    units=[i for i in range(denom) if gcd(i,denom)==1]
    miss=sum(all(not passed(c*pow(u,j,M)%M,M,sg) for j,c,sg in tests) for u in units)
    return F(miss,len(units))


@cache
def signed(v,r):
    acc=0
    tests=[]
    for j in range(1,8):
        c=int(L[j-1].eval(r))
        acc+=c*(v-r)**j
        assert 384%(M//gcd(M,acc))==0
        tests.append((j+1,(-acc)%M,c))
    return tests


@cache
def types():
    rows=[]
    for factors in FACT:
        data=[]
        for f,m in factors:
            assert m==1
            d=[h.rem(f) for h in L]
            assert all(not h.is_zero for h in d)
            data.append((f,tuple(j for j,h in enumerate(d,1) if h.degree()>0)))
        rows.append(data)
    return rows


def high_seven(v):
    assert int(P.eval(v))%M==0
    t0=(v*v-133)//4
    x0=(t0*t0-77)//4
    signed_branches=[]
    residual=[]
    for j in J:
        a0=isqrt(24*j-71)
        assert a0*a0==24*j-71
        for a in [a0,-a0]:
            if all(passed(((x0-a)*u)**2%24,24,a) for u in UNITS24):
                signed_branches.append(a)
            else:
                f=Poly((z*z-133)**2-16*(77+4*a),z)
                factors=f.factor_list()[1]
                assert all(g.degree()<=2 and m==1 for g,m in factors)
                residual.append(77+4*a)
    return sorted(signed_branches),sorted(residual)


def low(v,B,pay_ten):
    rows=types()
    cuts=sorted({F(1,16),B,F(1)}|{F(h,h+1) for h in range(1,9)}
                |{F(8,j) for j in range(8,129)})
    # For beta<1/16, sum the unsigned tail with d>=126. The infinite
    # geometric tail per branch is below 2^-124; 1e-33 covers all 37.
    loss=D('1e-33')
    for lo,hi in zip(cuts,cuts[1:]):
        beta=(lo+hi)/2
        weight=F(0)
        for i,row in enumerate(rows):
            if beta>B and not (pay_ten and i==10):
                continue
            for f,avail in row:
                dyn=sum(beta<F(j,j+1) or j in avail for j in range(1,9))
                dyn+=max(0,int(8/beta-1)-8)
                fixed=F(1)
                if f.degree()==1:
                    r=-int(f.nth(0))
                    h=sum(beta>F(k,k+1) for k in range(1,8))
                    fixed=unit_miss(tuple(signed(v,r)[:h]))
                weight+=fixed/2**dyn
        loss+=logq(hi/lo)*D(weight.numerator)/weight.denominator
    return loss+D('1e-54')


def phases(v):
    rows=[]
    for f,m in FACT[10]:
        assert m==1 and f.degree()==2
        coeff=[]
        for j in range(2,9):
            q,r=P.div(f**j)
            assert not r.is_zero
            c=(int(q.eval(v))*int(f.eval(v))**j)%M
            coeff.append((j,2*j-int(r.degree()),c,int(r.LC())))
        rows.append((f,coeff))
    return rows


def far(v,bottom):
    rows=phases(v)
    cuts=sorted({bottom,F(2)}|{F(2)-F(s,j) for f,a in rows for j,s,c,sg in a
                                  if bottom<2-F(s,j)<2})
    cost=D(0)
    for lo,hi in zip(cuts,cuts[1:]):
        beta=(lo+hi)/2
        for f,levels in rows:
            active=sum(j*(2-beta)>s for j,s,c,sg in levels)
            stable=tuple((j,c,sg) for j,s,c,sg in levels if j*(2-beta)<s)
            miss=unit_miss(stable)
            if int(f.nth(1))==0:
                assert miss==0 and levels[0][1]==2
            weight=2*miss/2**active
            cost+=logq((hi-1)/(lo-1))*D(weight.numerator)/weight.denominator
    return cost+D('1e-55')


def main():
    print("Root type multiplicities",Counter((f.degree(),a) for row in types() for f,a in row))
    for v,expected in [(69,[128,64,0]),(123,[384,192,0])]:
        signed_a,additional=high_seven(v)
        sig=[sum(128*unit_miss(tuple(signed(v,r)[:h])) for r in (-13,-11,11,13))
             for h in range(1,4)]
        assert sig==expected
        raw=1-low(v,F(1),False)
        print("class",v,"outer signed",signed_a,"remaining values",additional,
              "affine counts",list(map(int,sig)),"all-low",f"{raw:.10f}")
        if v==69:assert raw>D('.8558')
    near=D(1)/18
    far_cost=far(123,F(161,160))
    print("Row 10 far",f"{far_cost:.10f}","near",f"{near:.10f}")
    for B,bound in [(F(4,5),'.059'),(F(9,10),'.0233'),(F(23,25),'.0084'),(F(93,100),'.0011')]:
        small=low(123,B,True)
        margin=1-small-near-far_cost-D('1e-53')
        print("ten complete; other 18 through",B/8,"lower",f"{margin:.10f}")
        assert margin>D(bound)
if __name__=="__main__":main()
