"""Rational one-site reserves and small bilinear comparisons for ordinary factorizations."""
from fractions import Fraction as F
from eighth import prior


def main():
    cases=[
        (2,F(1,2),F(199,1000),F(1,1000)),
        (3,F(1,3),F(226,1000),F(6,1000)),
        (4,F(1,4),F(243,1000),F(10,1000)),
        (5,F(251,1000),F(1,4),F(26,1000)),
        (6,F(254,1000),F(253,1000),F(7,1000)),
        (7,F(255,1000),F(254,1000),F(43,10000)),
        (12,F(51,200),F(509,2000),F(51,10000)),
    ]
    for r,v,u,claim in cases:
        a=(1-v)/(r-1)
        assert v>u and 1-v>u
        reserve=1-prior.intensity(v)[1]-(r-1)*prior.intensity(a)[1]-18*prior.intensity(u)[1]
        assert reserve>claim
        print('factors',r,'long fraction',v,'cutoff',u,'limiting reserve',float(reserve))
    # An exterior root's cross coefficient loses two powers of p exactly.
    # The second digit instead has a nonzero linear frequency across the long input.
    checks=0
    for p in (3,5,7,11,13):
        for A in (1,2,17):
            if A%p==0:continue
            for x in range(1,p):
                for y in range(1,p):
                    for j in (2,3,4):
                        q=p**j
                        for u,v in [(1,1),(0,4),(7,3),(12,17)]:
                            f=lambda s,t:A*(x+p*s)*(y+p*t)+18
                            assert (f(u,v)-f(u,0)-f(0,v)+f(0,0))%q==(A*p*p*u*v)%q
                            assert (f(u+1,0)-f(u,0))%q== A*p*y%q
                            checks+=1
    print('modular bilinear and isolated second-level identities',checks)


if __name__=='__main__':
    main()
