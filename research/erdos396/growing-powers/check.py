"""Replay finite ingredients using integer arithmetic, without sampling large endpoints."""
from fractions import Fraction
from math import comb

def valuation(n,p):
    e=0
    while n%p==0:
        e+=1
        n//=p
    return e

def chain_counts(p,k,unit):
    """Counts by final carry and number of carries, fixing the units digit."""
    initial=int(2*unit>=p)
    counts={(initial,initial):1}
    for _ in range(k-1):
        nxt={}
        for (prev,total),v in counts.items():
            for carry in [0,1]:
                # For odd p, high digits number (p-1)/2+previous carry.
                weight=(p-1)//2+prev if p%2 else 1
                if not carry:weight=p-weight
                key=(carry,total+carry)
                nxt[key]=nxt.get(key,0)+v*weight
        counts=nxt
    return counts

def test_chain():
    from collections import Counter
    for p,k in [(2,7),(3,5),(5,4),(7,3),(11,3)]:
        for unit in range(p):
            exact=Counter()
            for n in range(unit,p**k,p):
                carries=valuation(comb(2*n,n),p)
                top=int(2*(n%(p**k))>=p**k)
                exact[top,carries]+=1
            assert exact==+Counter(chain_counts(p,k,unit))

def test_window():
    for k in range(1,9):
        w=2**k
        for n in range(w,5*w):
            actual=sum(valuation(n-i,2)for i in range(w))
            assert actual==w-1+valuation(n//w,2)

if __name__=='__main__':
    test_chain()
    test_window()
    assert Fraction(3,2)**-19==Fraction(524288,1162261467)
    assert Fraction('6.92e-26')/2**19>Fraction('1.31e-31')
    assert 1-Fraction(1,2)+Fraction(1,4)*(1-Fraction(1,2))==Fraction(5,8)
    print("Exact small-period carry counts, 2-power window identity and decimal bounds passed.")
