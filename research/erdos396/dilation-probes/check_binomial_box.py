"""Compare exact binomial gcds with the truncated-row and prime-power formulas."""
from functools import reduce
from math import comb, gcd

def valuation(n,p):
    v=0
    while n%p==0:
        n//=p
        v+=1
    return v

def levels(L,U,p):
    q=p
    s=0
    while q<=2*U:
        s+=L//q==U//q and 2*(L%q)>=q
        q*=p
    return s

cases=0
for L in range(1,81):
    for U in range(L,L+18):
        mixed=reduce(gcd,(comb(x+y,x) for x in range(L,U+1) for y in range(x,U+1)))
        diagonal=reduce(gcd,(comb(2*x,x) for x in range(L,U+1)))
        truncated=reduce(gcd,(comb(2*L,L-i) for i in range(min(U-L,L)+1)))
        assert mixed==truncated and diagonal in (mixed,2*mixed)
        for p in (2,3,5,7,11,13,17,19):
            q=1
            candidates=[]
            while q<=U:
                y=-(-L//q)*q
                if y<=U:
                    m,n=L//q,y//q
                    candidates.append(valuation(comb(m+n,m),p))
                    assert valuation(comb(L+y,y),p)==candidates[-1]
                q*=p
            assert levels(L,U,p)==valuation(mixed,p)==min(candidates)
            cases+=1
print('Interval/prime tests:',cases,'including complete rectangles, symmetric rows, and aligned endpoints')
