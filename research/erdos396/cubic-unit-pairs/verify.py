"""Direct proof replay for all sixteen four-fiber patterns in the 19-window."""
import hashlib
from math import isqrt
from pathlib import Path
import sys

import numpy as np

EXPECTED_SHA = "80f3cd4e2535285f9a5c5811d9646b60523f7caef6fb0506202af761a743da98"
LAST_LABELS = range(3, 19)


def local_constraints(p):
    """Count the roots of F(Z)-jD with their polynomial multiplicity over F_p."""
    x, t = np.ogrid[:p, :p]
    r = (-x - (1-x)*t) % p
    s = (x*t - 1) % p
    step = (-x*(1-x)*t*(1-t)) % p
    inverse = np.array([0] + [pow(z, -1, p) for z in range(1, p)])
    inverse_step = inverse[step]
    counts = np.zeros((p*p, 19), dtype=np.uint8)
    positions = np.arange(p*p).reshape(p, p)
    for z in range(p):
        label = (z*(z-r)*(z-s) % p) * inverse_step % p
        derivative = (3*z*z - 2*(r+s)*z + r*s) % p
        second = (6*z - 2*r - 2*s) % p
        multiplicity = 1 + (derivative == 0).astype(np.uint8)
        multiplicity += (derivative == 0) & (second == 0)
        used = (label < 19) & (step != 0)
        counts[positions[used], label[used]] += multiplicity[used]
    counts = counts.reshape(p, p, 19)
    allowed = [(counts[:, :, 2] == 3) & (counts[:, :, j] == 3) for j in LAST_LABELS]
    u = np.arange(p)
    orbit = np.array([u, (1-u) % p, inverse, inverse[(1-u) % p],
                      (u-1)*inverse % p, u*inverse[(u-1) % p] % p], dtype=np.uint8)
    return allowed, inverse, orbit


def main(table):
    assert hashlib.sha256(table.read_bytes()).hexdigest() == EXPECTED_SHA
    numer, denom = np.loadtxt(table, dtype=np.int64, comments="#", usecols=(1, 5), unpack=True)
    assert len(numer) == 1663449
    first_ok = [np.ones(len(numer), dtype=bool) for _ in LAST_LABELS]
    constraints = []
    for p in range(59, 224):
        if any(p % q == 0 for q in range(2, isqrt(p)+1)):
            continue
        allowed, inverse, orbit = local_constraints(p)
        residues = ((numer % p)*inverse[denom % p] % p).astype(np.uint8)
        assert residues.min() >= 2
        for mask, good in zip(first_ok, allowed):
            mask &= good.any(axis=1)[residues]
        constraints.append((residues, allowed, orbit))

    for column, (j, mask) in enumerate(zip(LAST_LABELS, first_ok)):
        first = np.flatnonzero(mask)
        remaining = 0
        for i in first:
            for v in range(6):
                candidates = np.arange(len(numer))
                for residues, allowed, orbit in constraints:
                    test = allowed[column][residues[i], orbit[v, residues[candidates]]]
                    candidates = candidates[test]
                    if not len(candidates):
                        break
                remaining += len(candidates)
        print(f"fourth label {j:2}   one-sided {len(first):2}   joint {remaining}", flush=True)
        assert remaining == 0


if __name__ == "__main__":
    main(Path(sys.argv[1]))
