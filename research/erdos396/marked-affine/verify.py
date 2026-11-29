"""Independent integer interval certificate; logarithms use rational atanh series."""
from fractions import Fraction as F
from functools import cache

Q = 10**20

@cache
def log_bounds(r):
    assert 1 <= r <= 2
    u = (r-1)/(r+1)
    terms = 22
    total = 2*sum(u**(2*j+1)/(2*j+1) for j in range(terms))
    tail = 2*u**(2*terms+1)/((2*terms+1)*(1-u*u))
    return total*Q//1, -(-(total+tail)*Q//1)

def ceil_div(a,b):
    return -(-a//b)

@cache
def shell(b):
    # Terms with d>=80 have total <2^-79; Q/2^79<1.
    v = 1
    for d in range(3,80):
        lo,hi=F(2,d+2),min(b,F(2,d+1))
        if lo < hi:
            v += ceil_div(log_bounds(hi/lo)[1],2**d)
    return v

def lower(theta, rest, R, B):
    cost = 7*shell(F(1,2))+ceil_div(rest*log_bounds(F(2))[1],1)+R*shell(B)
    total=0
    for i in range(200,400):
        margin=max(0,Q-cost-shell(1-F(i,400)))
        total += margin*log_bounds(F(i+1,i))[0]//Q
    return (1-theta)*total/Q

claims = (
    (F(3,5),F(4,5),15,[(F(1,4),'.02019'),(F(3,10),'.005602'),(F(8,25),'.00007517'),(F(641,2000),'.00000817')]),
    (F(3,5),F(4,5),16,[(F(3,10),'.004425'),(F(31,100),'.001268')]),
    (F(2,3),F(5,6),16,[(F(1,4),'.01110'),(F(3,10),'.0002393')]),
)
for theta,rest,R,entries in claims:
    for B,goal in entries:
        result=lower(theta,rest,R,B)
        assert result>F(goal),(B,result,goal)
        print("R",R,"N exponent",B/2,"rigorous lower",result)
