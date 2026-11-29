"""Replay the local three-pattern theorem for all pairs in nocluetoday's 115-form catalog."""
import csv
import hashlib
import itertools
import json
import math
import sys
from functools import lru_cache
from pathlib import Path

CATALOG_DIGEST = 'c4c61d14ad348a6e58efdb9dd7243dcea0da86f3dfdcde297c51b0e2081fd822'
PAIR_MODULI = (64,81,125,49,121,169,289,361,529,841,961,1369,1681,1849,2209,2809,3481,3721)
SMALL = [(2,9),(3,6),(5,4),(7,3)] + [(p,2) for p in (11,13,17,19,23,29,31,37,41,43,47)]
SMALL += [(p,1) for p in range(53,150) if all(p % d for d in range(2,math.isqrt(p)+1))]


def square(x):
    return x >= 0 and math.isqrt(x)**2 == x


@lru_cache(None)
def prime_factors(x):
    assert x != 0
    x = abs(x)
    factors = {}
    p = 2
    while p*p <= x:
        while x % p == 0:
            factors[p] = factors.get(p,0)+1
            x //= p
        p = 3 if p == 2 else p+2
    if x > 1:
        factors[x] = 1
    return factors


@lru_cache(None)
def sf(x):
    return (1 if x > 0 else -1) * math.prod(p for p,e in prime_factors(x).items() if e % 2)


@lru_cache(None)
def residues(m):
    return {v*v % m for v in range(m)}


@lru_cache(None)
def endpoint_mask(form,m):
    a,b = form
    sq = residues(m)
    return sum(1 << n for n in range(m) if (a*n+b) % m in sq)


def supported(J, options):
    m = len(J)
    support = {p for row in options for s in row for p in prime_factors(s) if p > max(2,max(J)-min(J))}
    masks = [(1 << len(row))-1 for row in options]
    rules = [[[] for _ in row] for row in options]
    for p in support:
        # With p>diameter(J), at most one t+j can be divisible by p. The
        # valuation parities are therefore either constant or have one exception.
        possible = {i for i,row in enumerate(options) if any(s%p == 0 for s in row)}
        if len(possible) >= m-1:
            continue
        for i in possible:
            vectors = []
            for eps in (1,p-1):
                vector = []
                for j,row in enumerate(options):
                    if j == i:
                        vector.append(masks[j])
                    else:
                        vector.append(sum(1 << k for k,s in enumerate(row)
                                          if pow((J[j]-J[i])*s % p,(p-1)//2,p) == eps))
                vectors.append(vector)
            for k,s in enumerate(options[i]):
                if s % p == 0:
                    rules[i][k].append(vectors)
    def search(domains):
        while True:
            old = domains[:]
            for i,bits in enumerate(domains):
                if bits.bit_count() != 1:
                    continue
                for vectors in rules[i][bits.bit_length()-1]:
                    available = [v for v in vectors if all(h & w for h,w in zip(domains,v))]
                    if not available:
                        return
                    if len(available) == 1:
                        domains = [h & w for h,w in zip(domains,available[0])]
            if old == domains:
                break
        unresolved = [i for i,h in enumerate(domains) if h.bit_count() > 1]
        if not unresolved:
            values = [row[h.bit_length()-1] for row,h in zip(options,domains)]
            for p in support:
                odd = [i for i,s in enumerate(values) if s % p == 0]
                if len(odd) in (0,m):
                    continue
                if len(odd) not in (1,m-1):
                    return
                if len(odd) == 1:
                    i = odd[0]
                    unit_classes = values
                else:
                    i = next(j for j in range(m) if j not in odd)
                    unit_classes = [s//p if s%p==0 else s*p for s in values]
                signs = {pow((j-J[i])*s % p,(p-1)//2,p)
                         for k,(j,s) in enumerate(zip(J,unit_classes)) if k != i}
                if len(signs) > 1:
                    return
            yield tuple(values)
            return
        i = min(unresolved,key=lambda k:(domains[k].bit_count(),-sum(map(len,rules[k]))))
        for k in range(len(options[i])):
            if domains[i] >> k & 1:
                new = domains[:]
                new[i] = 1 << k
                yield from search(new)
    return list(search(masks))


def remove_locally_impossible(f,g,J,options,patterns):
    if not patterns:
        return []
    live = (1 << len(patterns))-1
    choices = []
    for i,row in enumerate(options):
        table = []
        for mask in range(1 << len(row)):
            signs = {s for k,s in enumerate(row) if mask >> k & 1}
            table.append(sum(1 << k for k,ss in enumerate(patterns) if ss[i] in signs))
        choices.append(table)
    for p,e in SMALL:
        modulus = p**e
        sq = residues(modulus)
        endpoints = endpoint_mask(f,modulus) & endpoint_mask(g,modulus)
        ns = [n for n in range(modulus) if endpoints >> n & 1]
        if not ns:
            return []
        units = (1,3,5,7) if p == 2 else (1,next(i for i in range(2,p) if pow(i,(p-1)//2,p) != 1))
        admitted = 0
        for unit in units:
            for scale in (unit,p*unit):
                lines = itertools.chain(((1,t) for t in range(modulus)),((t,1) for t in range(0,modulus,p)))
                for v,u in lines:
                    if not any(scale*(v*n+u) % modulus in sq for n in ns):
                        continue
                    use = live
                    for j,row,table in zip(J,options,choices):
                        val = scale*(v*j+u)
                        mask = sum(1 << k for k,s in enumerate(row) if val*s % modulus in sq)
                        use &= table[mask]
                        if not use:
                            break
                    admitted |= use
                    if admitted == live:
                        break
                if admitted == live:
                    break
            if admitted == live:
                break
        live &= admitted
        if not live:
            return []
    return [ss for k,ss in enumerate(patterns) if live >> k & 1]


def dependent(f,g):
    a,b = f
    c,d = g
    w = math.isqrt(a*c)
    r,s = a//math.gcd(a,w),w//math.gcd(a,w)
    delta = s*s*b-r*r*d
    assert delta and s*s*a == r*r*c
    factors = [1]
    for p,e in prime_factors(delta).items():
        factors = [h*p**i for h in factors for i in range(e+1)]
    ns = set()
    for v0 in factors:
        for v in (v0,-v0):
            u = delta//v
            if (u+v) % (2*s):
                continue
            X = (u+v)//(2*s)
            n,rem = divmod(X*X-b,a)
            if n >= 18 and rem == 0 and square(c*n+d):
                ns.add(n)
    for n in ns:
        demand = sum(((n-j)&-(n-j)).bit_length()-1 for j in range(18))
        assert n.bit_count() < demand
    return ns


def main():
    src = Path(sys.argv[1]).read_bytes()
    assert hashlib.sha256(src).hexdigest() == CATALOG_DIGEST
    catalog = []
    for line in csv.reader(src.decode().splitlines()):
        a,h,mask = map(int,line)
        assert mask == sum(1 << j for j in range(18) if square(a*j+h))
        catalog.append((a,h))
    assert len(catalog) == len(set(catalog)) == 115
    part,parts = map(int,sys.argv[2:]) if len(sys.argv)>2 else (0,1)
    total = [0,0,0]
    pairpoints = set()
    top = set()
    for n,(f,g) in enumerate(itertools.combinations(catalog,2)):
        if n % parts != part:
            continue
        if square(f[0]*g[0]):
            total[0] += 1
            pairpoints.update(dependent(f,g))
            continue
        if any(not endpoint_mask(f,m)&endpoint_mask(g,m) for m in PAIR_MODULI):
            total[1] += 1
            continue
        total[2] += 1
        J,first,second = [],[],[]
        for j in range(18):
            x,y = f[0]*j+f[1],g[0]*j+g[1]
            if square(x) or square(y) or sf(x) == sf(y):
                continue
            J.append(j)
            first.append(sf(x))
            second.append(sf(y))
        assert 6 <= len(J) <= 12
        if len(J) == 6:
            top.add(tuple(sorted((f,g))))
        known = {(1,)*len(J),tuple(first),tuple(second)}
        options = [sorted({1,x,y}) for x,y in zip(first,second)]
        possible = supported(J,options)
        assert known <= set(possible)
        mixed = [ss for ss in possible if ss not in known]
        assert not remove_locally_impossible(f,g,J,options,mixed), (f,g)
    if parts == 1:
        assert total == [729,677,5149]
        assert len(pairpoints) == 239 and max(pairpoints) == 2786
        cases = json.loads(Path(__file__).with_name('certificates.json').read_text())
        assert top == {tuple(sorted(map(tuple,c['forms']))) for c in cases}
    print(part,parts,total,len(pairpoints),sorted(top),flush=True)


if __name__ == '__main__':
    main()
