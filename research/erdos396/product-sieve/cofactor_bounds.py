"""Certified first-moment bounds after the complementary-prime upper sieve."""
from fractions import Fraction as Q
from math import gcd
from sparse_checks import log_bounds


def selberg_check():
    # Check the optimal Selberg quadratic form with the actual product local law.
    primes = [7, 11, 13, 17, 19, 23]
    scale, inputs = 260, 8
    divisors = {1: ()}
    for p in primes:
        divisors.update({d*p:f+(p,) for d,f in list(divisors.items()) if d*p<=scale})
    def local(ps):
        value = Q(1)
        for p in ps:
            value *= Q((p-1)**(inputs-1), p**inputs)
        return value
    def h(ps):
        value = Q(1)
        for p in ps:
            g=local((p,))
            value *= g/(1-g)
        return value
    G=sum(map(h,divisors.values()))
    weights={}
    for d,f in divisors.items():
        rem=sum(h(e) for k,e in divisors.items() if gcd(d,k)==1 and k*d<=scale)
        weights[d]=(-1)**len(f)*h(f)/local(f)*rem/G
    quad=sum(v*weights[e]*local(set(divisors[d])|set(divisors[e]))
             for d,v in weights.items() for e in weights)
    assert weights[1]==1 and quad==1/G
    print('Selberg quadratic form replayed with',len(divisors),'divisors')


def bounds():
    v=Q(5,8)
    h=1-v
    a=Q(706,1000)
    b=Q(885,1000)
    upper=h/a+2*((1-h/a)*log_bounds((a-h)/(v-h))[1]-(a-v)/a)
    lower=h/b-2*((1-b)/b-(1-h/b)*log_bounds((1-h)/(b-h))[0])
    giant_upper=log_bounds(2*v)[1]+upper
    giant_lower=log_bounds(2*v)[0]+lower
    e3=sum(Q(1,2**(k-1))*log_bounds(Q(k+1,k))[1] for k in range(3,80))+Q(1,2**78)
    global_upper=18*(e3+log_bounds(3*v)[1]+upper)
    print('giant tail mass bounds',float(lower),float(upper))
    print('sqrt-smooth lower and upper',float(1-giant_upper),float(1-giant_lower))
    print('expected global misses at most',float(global_upper))
    print('at most 23, at least 4 smooth',float(1-global_upper/24),float(1-18*giant_upper/15))
    assert 1-global_upper/24>Q(1505,100000)
    assert 1-18*giant_upper/15>Q(5438,100000)
    assert 1-giant_upper>Q(21199,100000)
    assert 1-giant_lower<Q(37866,100000)

if __name__=='__main__':
    selberg_check()
    bounds()
