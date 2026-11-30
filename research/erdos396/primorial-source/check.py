"""Exact finite checks and directed bounds on the inflated first-moment loss."""

from fractions import Fraction as F
from math import comb
from pathlib import Path
from runpy import run_path


root = Path(__file__).resolve().parents[1]
log_bounds = run_path(str(root / "fixed-shift" / "check.py"))["log_bounds"]


def rate_upper(a, scale):
    stop = max(100,scale+80)
    total = F()
    for j in range(scale,stop):
        rate = F(sum(comb(j-1,h) for h in range(min(a,j))), 2**(j-1))
        total += rate*log_bounds(F(j+1,j))[1]
    # After j=stop, the geometric shell bounds decrease by a factor below 3/4.
    assert stop > 3*a+2
    tail = F(sum(comb(stop-1,h) for h in range(min(a,stop))), 2**(stop-1)*stop)
    return total+4*tail


def vp(n,p):
    k=0
    while n%p==0:
        n//=p
        k+=1
    return k


def valuation(n,p):
    q=p
    result=0
    while q<=2*n:
        result+=2*(n%q)>=q
        q*=p
    return result


def check_roots():
    cases=0
    for K,shift,prime in ((210,4,13),(2310,9,17),(30030,3,23),(385,7,13)):
        for index in range(8):
            new_residue = (index-shift)*pow(K,-1,prime)%prime
            for residue in (index,new_residue):
                for h in (2,3,4):
                    modulus=prime**h
                    sequence=[K*(residue+k*prime)+shift for k in range(8)]
                    assert all((v-u)%modulus==(K*prime)%modulus for u,v in zip(sequence,sequence[1:]))
                    cases+=1
    return cases


def check_examples():
    principals=(2,3,5,7,11,13,17,19,23)
    tests=0
    for K in (2*3*5,2*3*5*7,2*3*5*7*11,2*3*5*7*11*13):
        for v in range(30,110):
            for shift in (0,1,4):
                n=K*v+shift
                for p in principals:
                    actual=valuation(n,p)
                    H=0
                    m=n
                    carry=0
                    while m or carry:
                        m,digit=divmod(m,p)
                        carry=int(2*digit+carry>=p)
                        H+=carry
                    assert H==actual
                    for w in (3,5):
                        old=sum(vp(v-j,p) for j in range(w))
                        stretched=sum(vp(K*(v-j),p) for j in range(w))
                        assert stretched==old+w*vp(K,p)
                        new=sum(vp(n-j,p) for j in range(w))
                        assert (new<=H)==(new<=actual)
                        tests+=1
    return tests


if __name__=="__main__":
    for a in (1,2,3):
        for scale in (8,10,12,16,20,32):
            rate=rate_upper(a,scale)
            print(a,scale,format(float(rate),".11g"),format(float(1-37*rate),".11g"))
    assert 1-37*rate_upper(1,10)>F(".9872")
    assert 1-19*rate_upper(1,10)>F(".9934")
    assert 1-37*rate_upper(1,20)>F(".999993")
    delay=run_path(str(root / "complete-fraction" / "one_row.py"))["density_bounds"]
    claims={(1,2):(".68088",".68095"),(1,4):(".95213",".95215"),
            (1,10):(".99965573",".99965588"),(2,4):(".77348",".77353"),
            (3,6):(".81611",".81615")}
    for power,scale in ((1,2),(1,3),(1,4),(1,6),(1,10),(2,4),(3,6)):
        left,right=delay(20000,45,scale,power)
        if (power,scale) in claims:
            lower,upper=map(F,claims[power,scale])
            assert lower < left < right < upper
        print("exact anchor",power,scale,format(float(left),".10g"), format(float(right),".10g"))
    print(check_roots(),"root-progression phases")
    print(check_examples(),"carry and stretched-demand identities")
