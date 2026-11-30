"""Independent 381-shape replay by direct evaluations in all 32 fields."""
from fractions import Fraction
from hashlib import sha256
from itertools import combinations
from math import gcd, isqrt
from pathlib import Path
import sys
import numpy as np


def field_table(p):
    x, t = np.ogrid[:p, :p]
    r = (-x-(1-x)*t) % p
    s = (x*t-1) % p
    step = (-x*(1-x)*t*(1-t)) % p
    inverse = np.array([0] + [pow(i,-1,p) for i in range(1,p)])
    positions = np.arange(p*p).reshape(p,p)
    counts = np.zeros((p*p, p), dtype=np.uint8)
    for z in range(p):
        label = (z*(z-r)*(z-s) % p)*inverse[step] % p
        derivative = (3*z*z-2*(r+s)*z+r*s) % p
        second = (6*z-2*r-2*s) % p
        multiplicity = 1 + (derivative == 0).astype(np.uint8)
        multiplicity += (derivative == 0) & (second == 0)
        counts[positions, label] += multiplicity
    split = (counts.reshape(p,p,p) == 3)
    split[:2,:,:] = False
    split[:,:2,:] = False
    # Contiguous residue-pair matrices avoid striding through the ordinate dimension.
    return np.ascontiguousarray(split.transpose(2,0,1)), inverse


def orbit(u):
    return (u, 1-u, 1/u, 1/(1-u), (u-1)/u, u/(u-1))


def main(path):
    digest = "80f3cd4e2535285f9a5c5811d9646b60523f7caef6fb0506202af761a743da98"
    assert sha256(path.read_bytes()).hexdigest() == digest
    numer, denom = np.loadtxt(path, dtype=np.int64, comments="#", usecols=(1,5), unpack=True)
    assert len(numer) == 1663449
    fields = []
    for p in range(59,224):
        if any(p%q==0 for q in range(2,isqrt(p)+1)):
            continue
        table, inverse = field_table(p)
        residues = ((numer%p)*inverse[denom%p]%p).astype(np.uint8)
        fields.append((p, table, inverse, residues))
    patterns = total = 0
    for d in range(3,19):
        for a,b in combinations(range(1,d),2):
            if gcd(d,gcd(a,b))!=1 or (a,b)>(d-b,d-a):
                continue
            patterns += 1
            tests = []
            for p,table,inverse,residues in fields:
                good = table[b*inverse[a]%p] & table[d*inverse[a]%p]
                first = good.any(axis=1)
                tests.append((float(first.mean()), first, good, residues, p))
            tests.sort(key=lambda item:item[0])
            viable = np.flatnonzero(tests[0][1][tests[0][3]])
            for _, first, _, residues, _ in tests[1:]:
                viable = viable[first[residues[viable]]]
                if not len(viable):
                    break
            # Interchanging the second and third roots in the second fiber swaps x,t.
            # The canonical representative of each parameter is therefore viable.
            found = set()
            canonical = [Fraction(int(numer[i]),int(denom[i])) for i in viable]
            for j in viable:
                u = Fraction(int(numer[j]),int(denom[j]))
                for v in set(orbit(u)):
                    keep = np.ones(len(viable), dtype=bool)
                    for _, _, good, residues, p in tests:
                        tv = v.numerator*pow(v.denominator,-1,p)%p
                        keep &= good[residues[viable],tv]
                        if not keep.any():
                            break
                    found.update((canonical[i],v) for i in np.flatnonzero(keep))
            if found:
                print("found",a,b,d,*sorted(found),flush=True)
            total += len(found)
    print("patterns", patterns, "distinct normalized pairs in them", total)
    assert (patterns,total)==(381,12)


if __name__=="__main__":
    main(Path(sys.argv[1]))
