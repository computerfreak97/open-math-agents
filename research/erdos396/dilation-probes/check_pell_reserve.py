"""Replay the nonunit place and the elementary cyclic-lattice bound."""
from fractions import Fraction as F
from math import isqrt

u = F(73,90)
seed_s = 1061
seed_t = 456503
seed_h = seed_t-6
a = 624
v = F(a*a-73,2*(seed_h-a))
x, y = u*seed_s, v+a
assert v==F(389303,911746)
assert y*y==v*v+2*v*seed_h+73
assert x*x==u*u+2*u*seed_h+73
ell=1061
def residue(q):
    return q.numerator*pow(q.denominator,-1,ell)%ell
B = 6-(u+73/u)/2
N0=((B*B-109)**2-144)/3456
assert (residue(x),residue(y),residue(u/v),residue(N0))==(0,0,1,968)
assert F(33278729,17518635)==u/v and (u/v).numerator%73==0 and (u/v).numerator%(73**2)
print('seed',seed_s,seed_t,'v',v,'Y',y,'u/v', u/v)
print('at 1061: X,Y,u/v,N', residue(x),residue(y),residue(u/v),residue(N0))
checks=0
for d in range(1,145):
    m=isqrt(d)
    for n in range(d):
        seen={}
        pair=None
        for j in range(m+1):
            for k in range(m+1):
                t=(j+n*k)%d
                if t in seen:
                    h,l=seen[t]
                    pair=(j-h,k-l)
                    break
                seen[t]=(j,k)
            if pair:break
        assert pair and pair!=(0,0)
        assert max(abs(pair[0]),abs(pair[1]))<=m
        assert (pair[0]+n*pair[1])%d==0
        checks+=1
print('short-relation finite replays',checks)
