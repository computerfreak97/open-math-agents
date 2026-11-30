"""Exact checks for the only reducible exterior fiber and mixed differencing."""
from math import comb, factorial, gcd
from functools import reduce
from itertools import product


def valuation(n, p):
    result = 0
    while n % p == 0:
        n //= p
        result += 1
    return result


def seed():
    c = 70020105129170771310930252
    primes = (2, 3, 5, 7, 11, 13, 17)
    assert all(any((c-i) % p == 0 for i in range(18)) for p in primes)
    assert all(valuation(c-18,p) == valuation(6,p) for p in primes)
    assert any((c-i) % 9 == 0 for i in range(18))
    assert any((c-i) % 4 == 0 for i in range(18))
    diff = [reduce(gcd,(abs(valuation(d,p)-valuation(6,p)) for p in primes))
            for d in range(1,19)]
    assert diff == [int(d != 6) for d in range(1,19)]
    print('exterior fibers forced irreducible by seed valuations:',
          [18-d for d,g in enumerate(diff,1) if g == 1])


def differences():
    count = 0
    for D in range(1,9):
        p = 19
        for s in range(3,2*D+5):
            d = min(s-1,2*D)
            q = p**(s-d)
            for a in range(max(1,d-D),min(D,d-1)+1):
                b = d-a
                # Difference a times in x, b times in y at two basepoints;
                # all competing monomials must die, including lower digits.
                for u,v,x,y,dx,dy in [(2,3,0,1,1,1),(7,11,2,0,2,3)]:
                    modulus = p**s
                    power = 1+2*p+p*p
                    value = sum((-1)**(a-i+b-j)*comb(a,i)*comb(b,j)*power*
                                pow((u+p*(x+dx*i))*(v+p*(y+dy*j)),D,modulus)
                                for i,j in product(range(a+1),range(b+1)))
                    expected = (p**d*power*comb(D,a)*comb(D,b)*
                                u**(D-a)*v**(D-b)*factorial(a)*factorial(b)*dx**a*dy**b)
                    assert (value-expected) % modulus == 0
                    assert gcd(expected//p**d,q) == 1
                    count += 1
    print('mixed highest coefficients checked:',count)


if __name__ == '__main__':
    seed()
    differences()
