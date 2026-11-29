"""Full rational two-torsion descent and Cassels' pairing on the two-Selmer group."""
from fractions import Fraction
from functools import lru_cache
from itertools import combinations, product
from math import gcd, prod
from random import Random

from sage.all import AA, GF, QQ, Qp, ZZ, matrix, pari


def span(vectors):
    rows = {}
    for value in vectors:
        while value:
            pivot = value.bit_length()-1
            if pivot not in rows:
                rows[pivot] = value
                break
            value ^= rows[pivot]
    return rows


def reduce_row(value, basis):
    for pivot,row in sorted(basis.items(),reverse=True):
        if value >> pivot & 1:
            value ^= row
    return value


def local_class(value,p):
    if p == 0:
        return int(value < 0)
    a = Fraction(value)
    v = ZZ(a.numerator).valuation(p)-ZZ(a.denominator).valuation(p)
    a /= Fraction(p)**int(v)
    modulus = 8 if p==2 else p
    u = a.numerator*pow(a.denominator,-1,modulus)%modulus
    if p == 2:
        return int(v%2)+{1:0,3:6,5:4,7:2}[u]
    return int(v%2)+2*int(pow(u,(p-1)//2,p)!=1)


def model_roots(form, quartet):
    a,h=form
    indices=sorted(quartet)
    gaps=[j-indices[0] for j in indices[1:]]
    content=int(ZZ(prod(a*j+h for j in indices)).squarefree_part())
    scale=content*prod(gaps)
    roots=sorted(-scale//v for v in gaps)
    g=gcd(*(v-roots[0] for v in roots))
    square=prod(int(p)**(2*(int(e)//2)) for p,e in ZZ(g).factor())
    return tuple((v-roots[0])//square for v in roots)


@lru_cache(None)
def selmer(roots):
    primes=sorted({2,*[int(p) for x,y in combinations(roots,2) for p in ZZ(y-x).prime_divisors()]})
    generators=[-1,*primes]
    columns=[(j,s) for j in (0,1) for s in generators]
    equations=[]
    saturated=True
    for p in [0,*primes]:
        width=1 if p==0 else (3 if p==2 else 2)
        def pack(values):
            return sum(local_class(a,p)<<(width*i) for i,a in enumerate(values))
        points=[pack([prod(r-y for y in roots if y!=r) if v==r else r-v for v in roots]) for r in roots]
        def add(x):
            if x in roots:
                return
            vv=[x-r for r in roots]
            if not local_class(prod(vv),p):
                points.append(pack(vv))
        if len(span(points)) < width:
            if p==0:
                for x,y in zip(roots,roots[1:]):
                    add(Fraction(x+y,2))
            else:
                rand=Random(157+p)
                units=([1,3,5,7] if p==2 else set([*range(1,min(15,p)),*[rand.randrange(1,p) for _ in range(30)]]))
                depth=max(ZZ(y-x).valuation(p) for x,y in combinations(roots,2))+5
                for e in range(depth):
                    for r in roots:
                        for u in units:
                            add(r+u*p**e)
                            add(r-u*p**e)
                    if len(span(points))==width:
                        break
        basis=span(points)
        assert len(basis)<=width
        if len(basis)<width:
            saturated=False
            continue
        images=[reduce_row((local_class(g,p)<<(j*width))^(local_class(g,p)<<(2*width)),basis) for j,g in columns]
        equations.extend(sum((v>>h&1)<<j for j,v in enumerate(images)) for h in range(3*width))
    m=matrix(GF(2),len(equations),len(columns),[[n>>i&1 for i in range(len(columns))]for n in equations])
    triples=[]
    for vector in m.right_kernel().basis():
        d,e=[prod(g for j,g in enumerate(generators) if vector[len(generators)*i+j]) for i in range(2)]
        triples.append((d,e,d*e//gcd(d,e)**2))
    return primes,triples,saturated


def tangent_planes(roots,twist):
    out=[]
    for i in range(3):
        j,k=(i+1)%3,(i+2)%3
        c=[twist[j],-twist[k],roots[j]-roots[k]]
        pt=pari.qfsolve(pari.matdiagonal(c))
        assert len(pt)==3
        coeff=[int(a)*int(b) for a,b in zip(c,pt)]
        g=gcd(*coeff)
        form=[0]*4
        form[j],form[k],form[3]=[a//g for a in coeff]
        out.append(form)
    return out


def tangent_values(roots,twist,planes,p):
    def eval_at(w,tol):
        for signs in product((1,-1),repeat=3):
            pt=[a*b for a,b in zip(w,signs)]+[1]
            vals=[sum(a*b for a,b in zip(l,pt))for l in planes]
            if all(tol(v) for v in vals):
                return vals
    if p==0:
        for x in (QQ(roots[-1]+1),QQ(roots[0]+roots[1])/2):
            vals=[(x-r)/d for r,d in zip(roots,twist)]
            if min(vals)<=0:
                continue
            result=eval_at([AA(v).sqrt() for v in vals],bool)
            if result:
                return [1 if z>0 else -1 for z in result]
    else:
        K=Qp(p,32)
        rand=Random(p+222)
        def choices():
            for i in (2,4,6,8):
                for unit in ([1,3,5,7] if p==2 else [1]):
                    yield Fraction(unit,p**i)
            for r in roots:
                for d in twist:
                    for i in (2,4,6,8):
                        yield r+d*p**i
            units=([1,3,5,7] if p==2 else list(range(1,min(p,80)))+[rand.randrange(1,p) for _ in range(50)])
            depth=max(ZZ(y-x).valuation(p) for x,y in combinations(roots,2))+7
            for e in range(depth+1):
                for r in roots:
                    for u in units:
                        yield r+u*p**e
                        yield r-u*p**e
            for _ in range(10000):
                yield rand.randrange(1,20*p+1)+rand.choice(roots)
        for x in choices():
            if x in roots:
                continue
            vals=[Fraction(x-r,d) for r,d in zip(roots,twist)]
            if any(local_class(v,p) for v in vals):
                continue
            res=eval_at([K(QQ(v)).sqrt() for v in vals],lambda v: v and v.precision_relative()>=3)
            if res:
                return [QQ(z.lift()) for z in res]
    raise ArithmeticError(('missing local point',roots,twist,p))


@lru_cache(None)
def certified_rank(form,quartet):
    roots=model_roots(form,quartet)
    primes,triples,saturated=selmer(roots)
    upper=len(triples)-2
    if upper==1:
        return
    assert saturated and upper>=1
    rows=[]
    for d in triples:
        planes=tangent_planes(roots,d)
        row=[0]*len(triples)
        for p in [0,*primes]:
            h=tangent_values(roots,d,planes,p)
            for j,other in enumerate(triples):
                for a,b in zip(h,other):
                    symbol=pari.hilbert(a,b,p) if p else (-1 if a<0 and b<0 else 1)
                    row[j]^=int(symbol<0)
        rows.append(row)
    pairing=matrix(GF(2),rows)
    assert pairing==pairing.transpose() and all(pairing[i,i]==0 for i in range(len(rows)))
    assert upper-pairing.rank()==1
