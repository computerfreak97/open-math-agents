"""Exact local identities for the rough, power-free short seed lift."""
from collections import Counter, defaultdict
from itertools import combinations
from math import gcd
from seed_interval_check import factor


def unit_kernel_bound(modulus, exponent):
    result = 1
    for p, a in factor(modulus).items():
        if p != 2 or a <= 2:
            result *= gcd(exponent, (p - 1) * p ** (a - 1))
        else:
            result *= gcd(exponent, 2) * gcd(exponent, 2 ** (a - 2))
    return result


def main():
    kernels = 0
    for c in range(1, 151):
        units = [m for m in range(c) if gcd(m, c) == 1]
        for s in (2, 3, 4, 5, 6):
            fibres = Counter(pow(m, s, c) for m in units)
            assert set(fibres.values()) == {unit_kernel_bound(c, s)}
            kernels += len(fibres)
    print('unit-group power fibres checked', kernels)

    for c in (1, 2, 7, 24, 77, 144, 850):
        for d in (1, 5, 13):
            if gcd(c, d) != 1:
                continue
            for s in (2, 3, 4, 6):
                h, cut = 130, 8
                forced = set()
                switched = set()
                upper = 2*c*h+d
                for p in range(cut+1, upper+1):
                    if p**s > upper:
                        break
                    for t in range(h+1, 2*h+1):
                        if (c*t+d) % p**s == 0:
                            forced.add((t, p))
                for m in range(1, upper//(cut+1)**s+1):
                    if gcd(m,c) != 1:
                        continue
                    bound = unit_kernel_bound(c, s)
                    roots = [q for q in range(c) if (m*q**s-d)%c == 0]
                    assert len(roots) <= bound
                    for q in roots:
                        p = q + ((cut-q)//c + 1)*c
                        while m*p**s <= upper:
                            t = (m*p**s-d)//c
                            if h<t<=2*h:
                                switched.add((t,p))
                            p += c
                assert forced == switched
    print('direct and complementary power divisors agree')

    rows = [(210,1), (105,1), (70,1), (42,1)]
    vertices = list(range(1,241))
    tags = {t: {p for c,d in rows for p in factor(c*t+d) if p>23}
            for t in vertices}
    with_prime = defaultdict(list)
    for t in vertices:
        for p in tags[t]:
            with_prime[p].append(t)
    edge_pairs = {tuple(sorted((t,u))) for group in with_prime.values()
                  for t,u in combinations(group,2)}
    assert edge_pairs == {(t,u) for t,u in combinations(vertices,2) if tags[t]&tags[u]}
    assert all(len(group)<=len(rows)*(len(vertices)//p+1) for p,group in with_prime.items())
    picked = []
    pool = set(vertices)
    while pool:
        chosen = min(pool,key=lambda t:sum(bool(tags[t]&tags[u]) for u in pool))
        picked.append(chosen)
        pool = {u for u in pool if u!=chosen and not tags[u]&tags[chosen]}
    assert all(not tags[t]&tags[u] for t,u in combinations(picked,2))
    assert len(picked)*(len(vertices)+2*len(edge_pairs))>=len(vertices)**2
    print('finite packing: vertices, distinct edges, independent outputs',len(vertices),len(edge_pairs),len(picked))

if __name__ == '__main__':
    main()
