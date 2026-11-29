"""Recompute catalog eligibility, check affinely transported subsets, and count exclusions."""
import csv
import hashlib
import json
import math
import sys
from collections import Counter
from itertools import combinations
from pathlib import Path

ROOT=Path(__file__).resolve().parent
sys.path.insert(0,str(ROOT.parent/'paired-third'))
from verify_classes import CATALOG_DIGEST, PAIR_MODULI, endpoint_mask, sf, square


def signature(js,a,h):
    values=sorted(a*j+h for j in js)
    g=math.gcd(*values)
    values=tuple(v//g for v in values)
    return min(values,tuple(-v for v in values[::-1]))


def disk(forms,J,side,p):
    a,h=forms[side]
    assert a%p and all((a*j+h)%p for j in J)
    sq={i*i%p for i in range(p)}
    endpoints=[n for n in range(p) if all((u*n+v)%p in sq for u,v in forms)]
    assert endpoints and not all((a*j+h)%p in sq for j in J)
    possible=set()
    for t in range(p):
        for sign in (False,True):
            def accepts(value):
                value%=p
                return value==0 or (value in sq)==sign
            if all(accepts((a*j+h)*(t+j)) for j in J) and any(accepts(t+n)for n in endpoints):
                possible.add(t)
    assert possible=={h*pow(a,-1,p)%p}


def main():
    raw=Path(sys.argv[1]).read_bytes()
    assert hashlib.sha256(raw).hexdigest()==CATALOG_DIGEST
    forms=[tuple(map(int,line))[:2]for line in csv.reader(raw.decode().splitlines())]
    proofs=json.loads((ROOT/'proofs.json').read_text())
    rows=json.loads((ROOT/'coverage.json').read_text())
    by_id={i:(b,s)for i,b,s in rows}
    assert len(by_id)==len(rows)
    total=Counter();scope=Counter();used=set()
    for n,pair in enumerate(combinations(forms,2)):
        f,g=pair
        if square(f[0]*g[0]) or any(not(endpoint_mask(f,m)&endpoint_mask(g,m))for m in PAIR_MODULI):
            continue
        J=[]
        for j in range(18):
            x,y=f[0]*j+f[1],g[0]*j+g[1]
            if square(x) or square(y) or sf(x)==sf(y):
                continue
            J.append(j)
        for side,(a,h) in enumerate(pair):
            total[len(J)]+=1
            ident=2*n+side
            if ident not in by_id:
                continue
            ref,subset=by_id.pop(ident)
            used.add(ref)
            item=proofs[ref]
            base=item['indices'];A,H=item['form'];p=item['prime']
            assert len(subset)>=5 and len(set(subset))==len(subset)==len(set(base))==len(base)
            assert set(subset)<=set(J)
            assert signature(subset,a,h)==signature(base,A,H)
            assert math.gcd(*(j-min(subset)for j in subset))%p
            assert math.gcd(*(j-min(base)for j in base))%p
            if 'endpoint_forms'in item:
                assert set(map(tuple,item['endpoint_forms']))==set(pair)
                assert tuple(item['form'])==(a,h) and set(base)==set(subset)==set(J)
            disk(pair,J,side,p)
            scope[len(J)]+=1
    assert sum(total.values())==10298 and not by_id and used==set(range(len(proofs)))
    print('target branches by number of missing shifts',sorted(total.items()))
    print('certified branches by number of missing shifts',sorted(scope.items()))
    assert scope==total
    print('total certified',sum(scope.values()),'of',sum(total.values()))


if __name__=='__main__':
    main()
