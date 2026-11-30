"""Finite exact CRT replay of prime allocation and moving-stride Kummer supply."""
from math import gcd, prod
from sympy import Poly, Symbol, cyclotomic_poly, isprime, primitive_root

X=Symbol("X")


def choose_primes(count):
    selected=[]
    candidate=3001
    while len(selected)<count:
        if isprime(candidate):
            selected.append(candidate)
        candidate+=30
    return selected


def valuation(n,p):
    a=0
    while n%p==0:
        a+=1
        n//=p
    return a


def kummer(n,p):
    supply=0
    power=p
    while power<=2*n:
        supply+=int(2*(n%power)>=power)
        power*=p
    return supply


def run():
    labels=[(e,Poly(cyclotomic_poly(2*e,X),X)) for e in (1,3,5,15)]
    counts=[4,7,9,12]
    available=iter(choose_primes(sum(counts)))
    blocks=[]
    T,Q=0,1
    for (e,f),n in zip(labels,counts):
        ps=[next(available) for _ in range(n)]
        for p in ps:
            root=pow(int(primitive_root(p)),(p-1)//(2*e),p)
            assert f.eval(root)%p==0
            for other,g in labels:
                if other!=e:
                    assert g.eval(root)%p
            T+=Q*((root-T)*pow(Q,-1,p)%p)
            Q*=p
        blocks.append(ps)
    for delta in range(1000):
        t=T+Q*(Q+delta)
        n=t**15+1
        if all(valuation(n,p)==1 and kummer(n,p)>=3 for ps in blocks for p in ps):
            break
    else:
        raise ArithmeticError("No replay parameter in expected finite search")
    for (e,f),ps in zip(labels,blocks):
        h=prod(ps)
        assert f.eval(t)%h==0 and gcd(int(f.eval(t))//h,Q)==1
    print("designated counts and exact full-window multiplicities:",counts,"all one")
    print("modulus bits, parameter bits, dyadic free-coordinate increment:",Q.bit_length(),t.bit_length(),delta)
    print("minimum genuine binomial supply across all planted bases:",min(kummer(n,p) for ps in blocks for p in ps))


if __name__=="__main__":
    run()
