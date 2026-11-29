"""Verify ECPP primality and exact deficient Kummer valuations at the trace endpoints.

Run with Python 3 and PARI/GP on PATH. All certificates are local.
"""
import gzip
import json
from math import comb
from pathlib import Path
import subprocess

HERE = Path(__file__).resolve().parent
SEED = 70020105129170771310930252


def trace(x, n):
    # Return alpha^n+alpha^(-n) using the neighboring pair at floor(n/2).
    def pair(k):
        if k == 0:
            return 2, x
        a,b = pair(k//2)
        ab = a*b-x
        return (a*a-2,ab) if k%2 == 0 else (ab,b*b-2)
    return pair(n)[0]


def index_factor(a, ell):
    prev, cur = 2, a
    result = 1
    for _ in range(ell//2):
        result += cur
        prev, cur = cur, a*cur-prev
    return result


def block_carries(j, Q, k, p):
    # Stop on reaching the lower bound p^2 in the tested row.
    place, spill, doubling, count = 1,j,0,0
    for m in range(Q+1):
        coefficient = 2*Q*comb(Q+m,2*m)//(Q+m)
        spill, block = divmod(spill + coefficient*place, p*p)
        high, low = divmod(block,p)
        for digit in (low,high):
            doubling = int(2*digit + doubling >= p)
            count += doubling
            if count == 2:
                return count
        place *= k
    while spill:
        spill, digit = divmod(spill,p)
        doubling = int(2*digit + doubling >= p)
        count += doubling
    return min(count,2)


def direct_kummer(n, p):
    total, incoming = 0, 0
    while n:
        n, digit = divmod(n,p)
        incoming = int(2*digit+incoming >= p)
        total += incoming
        if total == 2:
            return total
    return total


def main():
    directory = HERE/'trace-edge-certificates'
    rows = json.loads((directory/'indices.json').read_text())
    endpoints, values, commands = [], set(), []
    for j, ell, complement, expected in rows:
        a = SEED-j
        factor = index_factor(a,ell)
        prime, remainder = divmod(factor,complement)
        assert not remainder
        certified = json.loads(gzip.decompress((directory/f'{j}-{ell}.json.gz').read_bytes()))
        assert certified[0][0] == prime
        commands.append(f'print(primecertisvalid({json.dumps(certified,separators=(",",":"))}))')
        Y = trace(a,ell)
        k = (a-2)*complement**2
        assert Y-2 == k*prime**2
        failed = []
        for Q in range(1,161):
            count = block_carries(j,Q,k,prime)
            if count < 2:
                failed.append([Q,count])
        assert failed == expected
        # Independently use the full endpoint and base-p digits for all reported failures.
        for Q,count in failed:
            n = j + trace(Y,Q)
            assert (n-(j+2)) % (prime*prime) == 0
            assert direct_kummer(n,prime) == count
            endpoints.append((j,ell*Q))
            values.add(n)
        print('center',j,'index',ell,'prime digits',len(str(prime)),'deficient',len(failed))
    assert len(values) == len(set(endpoints)) == len(endpoints)
    run = subprocess.run(['gp','-q','-f'],input='\n'.join(commands)+'\n',
                         text=True,capture_output=True,check=True)
    assert run.stdout.splitlines() == ['1']*len(rows), (run.stdout,run.stderr)
    print('Certified trace parameters:',len(endpoints))


if __name__ == '__main__':
    main()
