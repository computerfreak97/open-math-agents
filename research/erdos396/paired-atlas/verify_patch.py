"""Replay an elliptic height certificate at increased precision."""
from functools import lru_cache
import hashlib
import json
from pathlib import Path
import sys
from sage.all import *
from sage.repl.preparse import preparse

from auxiliary import restrict
from descent import certified_rank
from pole import check_away, expansions, quotient
from models import model
from local_heights import check as check_bielliptic
from verify_global import SOURCE_DIGEST, specialize

ROOT=Path(__file__).resolve().parent


def bielliptic_expansion(src,form,quartets,p):
    m=model(form,quartets)
    b,c,kx,ky,f,curves,points,_=m
    for q,e,point in zip(quartets,curves,points):
        certified_rank(form,tuple(q))
        assert point.order()==Infinity and e.is_ordinary(p) and e.discriminant().valuation(p)==0
    env=dict(globals(),qa=kx,ka=ky)
    exec(src,env)
    rho,epsilon=env['quadratic_chabauty_bielliptic'](f,ZZ(p),ZZ(14),Omega=[0])
    M=rho.prec()
    tail=M-floor(log(M)/log(p))-floor(log(M-1)/log(p))+epsilon
    v=min(rho[i].valuation()for i in range(1,M))
    assert tail>v and all(rho[i].precision_absolute()>v for i in range(1,M))
    center=QQ(form[1])/form[0]
    slope=kx/2*(1/(center+b)-1/(center+c))
    assert slope.valuation(p)==0
    k=GF(p);T=PolynomialRing(k,'T')
    return T([0]+[k(rho[i]/QQ(p)**v)*k(slope)**i for i in range(1,M)])


def verify_branch(data,source,primitive):
    form=tuple(data['form']);J=tuple(data['indices']);p=int(data['prime'])
    assert ZZ(p).is_prime() and p>=5
    assert len(J)==len(set(J)) and all(form[0]*i+form[1] for i in J)
    live=set(range(p));simple=False
    if data['method']=='bielliptic':
        for first,second,values in data['curves']:
            assert set(first+second)<=set(J)
            m=model(form,(first,second))
            check_bielliptic(form,J,m)
            f=bielliptic_expansion(source,form,(first,second),p)
            assert f==f.parent()(values)
            live&={int(x)for x in f.roots(multiplicities=False)}
            simple|=bool(f[1])
    else:
        assert data['method']=='pole'
        for row in data['equations']:
            if row[0]=='aux':
                _,q,pole,primes=row
                assert set(q)<=set(J) and pole in q
                certified_rank(form,tuple(q))
                for v in primes:
                    assert ZZ(v).is_prime()
                    live=restrict(form,J,data.get('endpoint_forms',()),tuple(q),pole,p,v,live)
                continue
            kind,first,second,pole,x,y=row
            assert kind=='height'
            first,second=tuple(first),tuple(second)
            assert len(set(first))==len(set(second))==4 and pole in set(first)&set(second)
            assert (set(first)|set(second))<=set(J)
            for q in first,second:
                certified_rank(form,q)
            check_away(form,J,first,second,pole)
            a,b=expansions(form,first,pole,ZZ(p),primitive)
            c,d=expansions(form,second,pole,ZZ(p),primitive)
            assert int(a-c)==x and int(b-d)==y
            live={t for t in live if (x*t+y*t*t)%p==0}
            simple|=bool(x)
    assert simple and live=={0}


def main():
    raw=Path(sys.argv[1]).read_bytes()
    assert hashlib.sha256(raw).hexdigest()==SOURCE_DIGEST
    raw=raw.decode()
    c=specialize(raw)
    env=dict(globals())
    exec(preparse(raw.split('def coefficients_mod_pN(')[0]),env)
    data=json.loads((ROOT/'proofs.json').read_text())
    part,parts=(map(int,sys.argv[2:4]) if len(sys.argv)>2 else (0,1))
    start = int(sys.argv[4]) if len(sys.argv)>4 else part
    assert start % parts == part
    for i in range(start,len(data),parts):
        verify_branch(data[i],c,env['int_w1_b'])
        print('verified',i,flush=True)


if __name__=='__main__':
    main()
