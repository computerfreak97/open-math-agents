"""Replay both progressions, local pivot orders, phase sets and density margins."""
from collections import Counter
from decimal import Decimal as D, getcontext
from fractions import Fraction as F
from math import factorial,gcd,isqrt
from sympy import Poly,symbols,isprime

getcontext().prec=62
z=symbols('z')
E,W=785439071,303498429
q=F(34346,15577)
k=4*E*W
c=E*E+132*W*W
M=384*k**4
P=Poly(((z*z-c)**2-77*k*k)**2+71*16*k**4,z)
CASES=((8,13,364795505896297875073,(137,1321,137,421)),
       (10,3749,363320791912153210513,(1321,137,421,137)))
bases=[E,int(E*q)]
shifted=[Poly(z*z+s*2*b*z+2*b*b-c,z) for b in bases for s in (-1,1)]


def logq(f):
    return (D(f.numerator)/D(f.denominator)).ln()


def passed(n,m,sg):
    return 2*n>m or (2*n==m and sg>0) or (n==0 and sg<0)


def low():
    der=[P.diff((z,j)).exquo_ground(factorial(j)) for j in range(1,9)]
    patterns=Counter()
    for i in range(19):
        for h,e in (P-i*M).factor_list()[1]:
            rem=[d.rem(h) for d in der]
            assert e==1 and all(not r.is_zero for r in rem)
            patterns[h.degree(),tuple(j for j,r in enumerate(rem,1) if r.degree()>0)]+=1
    assert sum(patterns.values())==35 and all(d>=2 for d,_ in patterns)
    cuts=sorted({F(1,16),F(1)}|{F(j,j+1)for j in range(1,9)}|{F(8,j)for j in range(8,129)})
    loss=D('1e-33')
    for a,b in zip(cuts,cuts[1:]):
        beta=(a+b)/2
        for (deg,avail),n in patterns.items():
            d=sum(beta<F(j,j+1) or j in avail for j in range(1,9))+max(0,int(8/beta-1)-8)
            loss+=n*logq(b/a)/D(2)**d
    print('Root types',patterns,'all-19 loss',f'{loss:.10f}')
    return loss+D('1e-52')


def center(t,r):
    miss=[p for p in range(384) if gcd(p,384)==1]
    ans=[];a=0
    for j,coef in enumerate([4*r*(r*r-77),6*r*r-154,4*r],1):
        a+=coef*(t-r)**j
        miss=[p for p in miss if not passed((-a*pow(p,j+1,384))%384,384,coef)]
        ans.append(F(len(miss),128))
    return ans


def quadratics():
    for i,C in enumerate([33,129]):
        h=Poly((z*z-c)**2-k*k*C,z)
        assert h==shifted[2*i]*shifted[2*i+1]
        for f in shifted[2*i:2*i+2]:
            d=F(int(f.discriminant()),C)
            assert d>0 and isqrt(d.numerator)**2==d.numerator and isqrt(d.denominator)**2==d.denominator
    assert (q*q-1)*(33*q*q-129)==(q*(q*q-1)*F(E,2*W))**2


def theta(r):
    assert isprime(r) and r>43
    R=D(r);L=R*R
    one=D('.5')+D('.5')/R
    half=D('.5')+D('.5')/L
    error=(1+(L/2).ln())**2/(R*(R-1))+(1+(R/2).ln())**2/(L*(R-1))
    return [D(1),one,one*half,one*half**2+error+D('1e-52')]


def classes(v,rs):
    for f,r,C in zip(shifted,rs,[33,33,129,129]):
        assert M%(r**4)==0 and M%(r**5)!=0
        assert C%r!=0
        for j in range(2,9):
            Q,R=P.div(f**j)
            assert 2*j-R.degree()==(1 if j<=4 else 2*j-8)
            a=int(f.eval(v))**j*int(Q.eval(v))
            den=M//gcd(a,M)
            power=2 if j==2 else 4
            if j<=4:assert den%r**power==0 and den%r**(power+1)!=0


def far(r):
    th=theta(r)
    pts=[F(161,160),F(8,7),F(4,3),F(3,2),F(8,5),F(5,3),F(7,4),F(2)]
    dyn=[6,5,4,3,2,1,0];stable=[0,0,0,1,1,2,3]
    return sum(2*th[h]*logq((b-1)/(a-1))/D(2)**d
               for a,b,d,h in zip(pts,pts[1:],dyn,stable))+D('1e-52')


def main():
    quadratics()
    first=low()
    for selected,t,v,rs in CASES:
        assert (v*v-c-k*t)%(384*k)==0
        assert int(P.eval(v))%M==0
        x=(t*t-77)//4
        for i in (3,4,5,8,10,15,18):
            a=isqrt(24*i-71)
            for s in (a,-a):
                if all(passed(((x-s)*u)**2%24,24,s) for u in range(24) if gcd(u,24)==1):continue
                C=77+4*s
                assert C in (33,129) or C>=0 and isqrt(C)**2==C
        classes(v,rs)
        good=range(2) if selected==8 else range(2,4)
        other=range(2,4) if selected==8 else range(2)
        g=11 if selected==8 else 5;b=5 if selected==8 else 11
        assert all(center(t,r)==[0,0,0] for r in (-g,g))
        centered=sum(center(t,r)[2] for r in (-b,b));assert centered==F(1,2)
        # The nonzero centered mass admits the standard quadratic-character
        # transfer modulo 384, witnessed by a ramified prime outside 384.
        c_other=c+k*(11 if selected==10 else -5)
        witness=331 if selected==10 else 313
        assert c_other%witness==0 and c_other%(witness*witness)!=0 and isprime(witness)
        near=D(1)/18
        farcost=sum(far(rs[i]) for i in good)
        joint=1-first-near-farcost-D('1e-48')
        other_high=sum(theta(rs[i])[3] for i in other)+D('.5')
        strengthened=joint-2*other_high*logq(F(25,24))-D('1e-49')
        print('full row',selected,'low all 19 through N^(1/8)','near',f'{near:.8f}',
              'far',f'{farcost:.9f}','margin',f'{joint:.9f}',
              'other special row from N^(49/200)',f'{strengthened:.9f}')
        assert joint>D('.071') and strengthened>D('.009')
if __name__=='__main__':main()
