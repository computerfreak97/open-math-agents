"""Exact coefficient and local checks without expanding the large polynomial."""
from heapq import heapify, heappop, heappush
from math import gcd, isqrt, log1p, prod
from pathlib import Path
from runpy import run_path

HERE = Path(__file__).resolve().parent
seed = run_path(str(HERE.parent / 'positive-shift-obstructions' / 'verify.py'))
C0 = seed['N']
ROWS = [dict(row) for row in seed['REFERENCE_FACTORS']]
ROWS.append({2: 1, 3: 1, 311: 1, 4817: 1, 7789946459403533897: 1})
W = len(ROWS)
S = {p for row in ROWS for p in row}


def primes_through(n):
    data = bytearray(b'\x01') * (n + 1)
    data[:2] = b'\x00\x00'
    for p in range(2, isqrt(n) + 1):
        if data[p]:
            data[p*p::p] = bytes((n-p*p)//p+1)
    return [p for p in range(2,n+1) if data[p]]


def crt_add(a, m, b, n):
    return a + m * (((b-a)*pow(m, -1, n)) % n), m*n


def make_alignment():
    primes = primes_through(400000)
    markers = [p for p in primes if p > 350000 and p not in S][:W]
    # M=0 on every original prime and 1+M*(j+1)=s_j mod s_j^2.
    M = 0
    m = prod(S)
    for j,s in enumerate(markers):
        b = (s-1) * pow(j+1, -1, s*s)
        M,m = crt_add(M,m,b,s*s)
    assert M > 0 and M%prod(S) == 0
    bases = [1 + M*(j+1) for j in range(W)]
    assert all(B % (s*s) == s for B,s in zip(bases,markers))
    assert all(gcd(B,T) == 1 for i,B in enumerate(bases) for T in bases[:i])
    # Floating weights choose a balanced assignment only. All caps below
    # are then independently checked with the exact products of integers.
    heap = [(0.0,j) for j in range(W)]
    heapify(heap)
    groups = [[] for _ in range(W)]
    used = set(markers)
    for p in primes:
        if p in used or M % p == 0:
            continue
        loss,j = heappop(heap)
        groups[j].append(p)
        heappush(heap,(loss - log1p(-1/p),j))
        if heap[0][0] > 0.05131:  # -ln(0.95) is smaller
            break
    indices = [prod(g) for g in groups]
    assert all(20*prod(p-1 for p in g) < 19*d for g,d in zip(groups,indices))
    D = prod(indices)
    exponents = [(D//d) * pow(D//d, -1, d) for d in indices]
    assert all(e % d == int(i==j) for i,e in enumerate(exponents)
               for j,d in enumerate(indices))
    assert gcd(D,M) == 1
    assert all(D%s for s in markers)
    assert all((e>0) for e in exponents)
    return M,bases,groups,D,exponents


def vp(n,p):
    count=0
    assert n
    while n % p == 0:
        count += 1
        n //= p
    return count


def replay(M,bases,D,exponents):
    z,mod = 0,1
    max_demand=0
    for p in sorted(S):
        old = C0
        low = 1
        while low <= 2*old:
            low *= p
        demand = sum(row.get(p,0) for row in ROWS)
        max_demand=max(max_demand,demand)
        hmod = low * p**(2*demand+2)
        target = old + hmod - low
        Mpart = p**vp(M,p)
        precision = Mpart*hmod
        phi = precision//p*(p-1)
        # We use N(z)=-1+(C*(1+Mz)^D-1)/M; C is symbolic.
        coeff = prod(pow(B,e%phi,precision) for B,e in zip(bases,exponents)) % precision
        rhs = ((1+M*(target+1))*pow(coeff,-1,precision)) % precision
        assert rhs % Mpart == 1
        y = pow(rhs,pow(D,-1,hmod),precision)
        v = ((y-1)//Mpart*pow(M//Mpart,-1,hmod)) % hmod
        assert (coeff*pow(1+M*v,D%phi,precision)-1-M*(target+1)) % precision == 0
        assert all(vp((target-j)%hmod,p)==row.get(p,0) for j,row in enumerate(ROWS))
        power=p
        carries=0
        while power <= hmod:
            carries += 2*(target%power) >= power
            power*=p
        assert carries >= 2*demand
        z,mod=crt_add(z,mod,v,hmod)
    return mod.bit_length(),max_demand


def main():
    assert all(prod(p**v for p,v in row.items())==C0-j for j,row in enumerate(ROWS))
    M,bases,groups,D,exponents=make_alignment()
    print('rows',W,'seed primes',len(S),'M bits',M.bit_length(),'degree bits',D.bit_length())
    print('distinct index primes',sum(map(len,groups)),'max index prime',max(max(g) for g in groups))
    print('cyclotomic labels per row as powers of 2',[len(g) for g in groups])
    print('every maximal factor degree < (19/20)*D, certified by integer arithmetic')
    print('local CRT bits and largest 19-row valuation demand',replay(M,bases,D,exponents))


if __name__ == '__main__':
    main()
