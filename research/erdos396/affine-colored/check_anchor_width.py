"""Finite digit checks and numerical checks of the reciprocal-exponent mark law."""
from decimal import Decimal as D, localcontext
from fractions import Fraction as F
from itertools import product
from math import comb, factorial


def weak_fraction(digits,b):
    return F(sum(comb(digits,x) for x in range(min(b,digits+1))),2**digits)


def words():
    cells=0
    for p in (3,5,7,11,13):
        for length in range(1,5):
            counter=[0]*(length+1)
            for word in product(range(p),repeat=length):
                carry=0
                total=0
                for digit in word:
                    carry=int(2*digit+carry>=p)
                    total+=carry
                counter[total]+=1
                cells+=1
            states={(0,0):1}
            for _ in range(length):
                new={}
                for (previous,total),count in states.items():
                    for current in (0,1):
                        choices=(p+1)//2 if current==previous else (p-1)//2
                        key=(current,total+current)
                        new[key]=new.get(key,0)+count*choices
                states=new
            for i in range(length+1):
                assert counter[i]==sum(v for (_,j),v in states.items() if j==i)
            for b in range(1,length+2):
                exact=F(sum(counter[:b]),p**length)
                assert abs(exact-weak_fraction(length,b))<=F(length,2*p)
    print(cells,'native odd-base words and carry transitions')


def normalized_mass(t,b):
    """Return 2^(floor(t)-1) times the first 160 reciprocal shell masses."""
    j=int(t)
    total=D(0)
    for v in range(160):
        h=j+v
        lo=t if v==0 else D(h)
        probability=D(sum(comb(h-1,k) for k in range(b)))/D(2)**v
        total+=probability*(D(h+1)/lo).ln()
    return total


def bands():
    cases=0
    with localcontext() as ctx:
        ctx.prec=50
        for b in range(1,7):
            for j in (400,1600,6400):
                for fractional in ('0','.25','.5','.75','.975'):
                    s=D(fractional)
                    t=D(j)+s
                    mass=normalized_mass(t,b)
                    leading=D(j)**(b-2)*(2-s)/D(factorial(b-1))
                    assert abs(mass/leading-1)<D(40)/j
                    for y in (D('.25'),D('.75'),D(1),D('1.5')):
                        next_t=t+y
                        next_j=int(next_t)
                        survival=normalized_mass(next_t,b)/mass/D(2)**(next_j-j)
                        reference=(2-(next_t-next_j))/(2-s)/D(2)**(next_j-j)
                        assert abs(survival/reference-1)<D(35)/j
                    cases+=1
    print(cases,'boundary masses and',4*cases,'marked survival comparisons')


if __name__=='__main__':
    words()
    bands()
