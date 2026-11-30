"""Exact common-carry certification at all centers in a block."""
from math import prod
from sympy import primerange


def carries(n,p):
    value=0
    power=p
    while power<=2*n:
        value+=int(2*(n%power)>=power)
        power*=p
    return value


def robust(n,p,H):
    count=0
    power=p
    while power<=2*n:
        residue=n%power
        if 2*(residue-H)>=power and residue+H<power:
            count+=1
        power*=p
    return count


def crt(primes,width):
    r,stride=0,1
    for j,p in enumerate(primes):
        target=j%width
        r+=stride*((target-r)*pow(stride,-1,p)%p)
        stride*=p
    return r,stride


def run():
    small=list(primerange(17,70))
    r,q=crt(small,5)
    n=r+q*q
    direct=0
    for p in small:
        bound=robust(n,p,500)
        for h in range(-500,501):
            assert carries(n+h,p)>=bound
            direct+=1
    ps=list(primerange(401,2000))[:90]
    r,q=crt(ps,19)
    n=r+q*q
    radius=1<<(n.bit_length()//3)
    lower=min(robust(n,p,radius) for p in ps)
    assert lower>10
    assert all((n-j%19)%p==0 for j,p in enumerate(ps))
    assert all(carries(n+h,p)>=lower for h in [-radius,-1,0,1,radius] for p in ps)
    print("full small-block prime-center comparisons:",direct)
    print("large endpoint, common radius, common divisor bit lengths:",n.bit_length(),
          radius.bit_length(),(prod(ps)**lower).bit_length())
    print("number of allocated primes and simultaneously certified exponent:",len(ps),lower)


if __name__=="__main__":
    run()
