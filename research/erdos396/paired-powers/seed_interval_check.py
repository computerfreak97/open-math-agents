"""Certified dyadic tail bound and direct valuations for sliding seed lifts."""
from fractions import Fraction
from math import comb, gcd, lcm
from eighth import prior
from itertools import product


def tail(k,e):
    return Fraction(sum(comb(k,i) for i in range(e)),2**k)


def factor(n):
    fs={}
    q=2
    while q*q<=n:
        while n%q==0:
            n//=q
            fs[q]=fs.get(q,0)+1
        q+=1
    if n>1:
        fs[n]=fs.get(n,0)+1
    return fs


def supply(n,p):
    total=0
    modulus=p
    while modulus<=2*n:
        total+=2*(n%modulus)>=modulus
        modulus*=p
    return total


def main():
    peak=Fraction()
    for e in range(1,26):
        for k in range(5*e,5*e+100):
            ratio=Fraction(k+1,5*e)*tail(k,e)
            peak=max(peak,ratio)
            assert ratio<=Fraction(3,80)
    assert peak==Fraction(3,80)
    # (5e+1)/e * e^(-5e D(1/5||1/2)) at e>=4, using
    # exp(-5D(1/5||1/2)) = 5^5/(2^5*4^4).
    q=Fraction(5**5,2**5 * 4**4)
    assert (5+Fraction(1,4))*q**4<Fraction(6,32)
    for e in (1,2,3):
        assert Fraction(5*e+1,e)*tail(5*e,e)<=Fraction(6,32)
    print('exact finite tail maxima',peak,'width 19 reserve',1-19*peak)
    # If the only large simple prime has exponent >5/6, its residual
    # integer has height at most n^(1/6). All other rows have k>=6
    # for e=1. At e>=4 use the previous exact Chernoff-ratio bound.
    for e in (2,3,4):
        assert Fraction(5*e+1,5*e)*tail(5*e,e)<Fraction(7,320)
    assert Fraction(26,25)*q**5<Fraction(7,320)
    q30=Fraction(30**30,2**30*29**29)
    assert Fraction(61,60)*q30**2<Fraction(31,30*2**30)
    row_loss=Fraction(1,32)+Fraction(31,30*2**30)
    print('critical shell row loss',float(row_loss))
    for powers in (Fraction(1,5),Fraction(201,1000),Fraction(101,500)):
        new_loss=prior.intensity(powers)[1]
        reserve=1-19*(row_loss+new_loss)
        assert reserve>0
        print('new cutoff relative to seed',5*powers,'reserve',float(reserve))

    # A true width-18 seed caps p^e by (2n)^1/2 for p>36.
    q6=Fraction(6**6,2**6*5**5)
    for e in range(2,5):
        assert Fraction(6*e+1,6*e)*tail(6*e,e)<=Fraction(8,6*128)
    assert Fraction(31,30)*q6**5<Fraction(8,6*128)
    q21=Fraction(21**21,2**21*20**20)
    assert Fraction(43,42)*q21**2<Fraction(22,21*2**21)
    lucky=Fraction(2,64)+Fraction(22,21*2**21)
    assert Fraction(1,64)+Fraction(8,7)*Fraction(8,6*128)<lucky
    assert 2*Fraction(8,6*128)<lucky
    for powers in (Fraction(1,5),Fraction(101,500),Fraction(51,250)):
        reserve=1-18*lucky-19*prior.intensity(powers)[1]
        assert reserve>0
        print('true 18 to 19 cutoff relative to seed',3*powers,'reserve',float(reserve))
    # Cross-check carry marginal on a full digital block for arbitrary stride.
    count=0
    for p,k,A,c in product((2,3,5,7),range(1,4),(1,2,3,5,6,12,25,105),(0,1,8,53,137)):
        period=p**k
        a=A
        step=1
        while a%p==0:
            a//=p
            step*=p
        hs=[0]*(k+1)
        for t in range(period):
            n=c+A*t
            bits=sum(2*(n%(step*p**j))>=step*p**j for j in range(1,k+1))
            hs[bits]+=1
        initial=2*(c%step)>=step
        model={initial: {0:1}}
        for _ in range(k):
            later={}
            for previous,counters in model.items():
                for digit in range(p):
                    bit=2*digit+int(previous)>=p
                    dest=later.setdefault(bit,{})
                    for s,v in counters.items():
                        dest[s+bit]=dest.get(s+bit,0)+v
            model=later
        assert hs==[sum(row.get(i,0) for row in model.values()) for i in range(k+1)]
        count+=1
    print('complete progression digital laws',count)
    tested=0
    for w in range(2,9):
        for n in range(w+1,w+23):
            rows=list(range(n-w+1,n+1))
            base=lcm(*rows)
            demand={}
            for row in rows:
                for p,e in factor(row).items():
                    demand[p]=demand.get(p,0)+e
            stride=base
            for p in demand:
                if p<=11:stride*=p
            for i in range(1,20):
                out=n+i*stride
                cofactors=[(out-n+row)//row for row in rows]
                if all(gcd(q,base)==1 for q in cofactors):
                    assert all(gcd(x,y)==1 for j,x in enumerate(cofactors) for y in cofactors[:j])
                for p,e in demand.items():
                    assert (supply(out,p)>=e)==(sum((2*out)//p**j-2*(out//p**j)
                        for j in range(1,(2*out).bit_length()+1))>=e)
                tested+=1
    print('seed/cofactor and factorial-valuation checks',tested)


if __name__=='__main__':
    main()
