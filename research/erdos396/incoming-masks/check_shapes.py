"""Check the exact reduction to one unsolved, oriented scalar mask."""
from pathlib import Path
from itertools import combinations
from collections import Counter
from math import gcd
from functools import lru_cache
import sys
from sage.all import EllipticCurve, pari
sys.path.insert(0,str(Path(__file__).resolve().parents[1]/'nested-square-obstruction'))
from check_outer import complete_table,fixed_subtuple,always_good

def canon(R):
    scale=gcd(*(i-R[0] for i in R))
    I=tuple((i-R[0])//scale for i in R)
    J=tuple(I[-1]-i for i in reversed(I))
    return min((I,J),key=lambda S:sum(1<<i for i in S)),I

@lru_cache(None)
def trivial4(I):
    a,b,c,d=I;u=(b-a)*(d-c);v=(d-a)*(c-b)
    E=EllipticCurve([0,v-u,0,-u*v,0]).minimal_model()
    data=pari.ellrank(E.pari_curve())
    return data[1]==0 and E.torsion_order()==8

def main():
    table=complete_table(Path(sys.argv[1]))
    totals=Counter();residue=[]
    diagonal={528465,532547,532561,557123,565251,565257}
    for x in range(24):
        if x*x%24!=1:continue
        need=tuple(sorted({a for r in [1,5,7,11,13,17,19] for a in (r,-r)
                           if not always_good(x,a)}|{-19,19}))
        for omitted in combinations(need,2):
            req=tuple(i for i in need if i not in omitted)
            if fixed_subtuple(req,table):totals['GJX']+=1;continue
            assert len(req)==5
            I,oriented=canon(req)
            if any(trivial4(h) for h in combinations(I,4)):totals['rank zero']+=1;continue
            code=sum(1<<i for i in I)
            if code in diagonal:totals['six diagonal masks']+=1;continue
            if code==38917:
                assert oriented==I
                totals['38917 negative slope']+=1;continue
            assert code==532673 and oriented!=I
            assert req==(-19,-7,5,7,19)
            totals['remaining']+=1;residue.append((x,omitted))
    assert sum(totals.values())==228 and residue==[(7,(-11,17)),(19,(-11,17))]
    I=(0,6,7,13,19)
    assert [121+120*i for i in I]==[j*j for j in (11,29,31,41,49)]
    print(dict(totals),'remaining',residue)
if __name__=='__main__':main()
