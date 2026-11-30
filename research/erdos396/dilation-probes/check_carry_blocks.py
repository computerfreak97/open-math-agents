"""Replay the block boundary correction and stationary variance at finite lengths."""
from fractions import Fraction as F
from itertools import product


def carry_count(digits,p,start):
    c=start
    n=0
    for a in digits:
        c=int(2*a+c>=p)
        n+=c
    return n


def test(p):
    lengths=range(1,6) if p<=5 else range(1,5)
    count=0
    beta=F(0) if p==2 else F(1,p)
    for length in lengths:
        total=total2=0
        for digits in product(range(p),repeat=length):
            a,b=carry_count(digits,p,0),carry_count(digits,p,1)
            expected=0
            if p%2:
                for d in digits:
                    if 2*d!=p-1:break
                    expected+=1
            assert b-a==expected
            total+=a+b; total2+=a*a+b*b;count+=1
        den=2*p**length
        variance=F(total2,den)-F(total,den)**2
        predicted=F(length,4)+sum(F(length-j,2)*beta**j for j in range(1,length))
        assert variance==predicted
    return count


print('base, exact carry-block checks',[(p,test(p)) for p in (2,3,5,7,11)])
print('variance constant, odd base p',[(p,F(p+1,4*(p-1))) for p in (3,5,7,11)])
