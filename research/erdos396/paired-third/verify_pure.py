"""Use the authors' complete rational-point rows for a five-subset of each missing set."""
import hashlib
import itertools
import csv
from functools import lru_cache
from verify_classes import CATALOG_DIGEST, PAIR_MODULI, endpoint_mask, sf, square
import json
import math
import re
import sys
from pathlib import Path

DIGEST = '4525404786ebb22938cfb80d3e39239b59a352b2ccc45bc01bcaefffc41071ce'


@lru_cache(None)
def canonical(js):
    ds = [j-js[0] for j in js]
    g = math.gcd(*ds)
    ds = tuple(d//g for d in ds)
    reverse = tuple(ds[-1]-d for d in reversed(ds))
    return min(ds,reverse,key=lambda row:sum(1<<t for t in row))


def main():
    src = Path(sys.argv[1]).read_bytes()
    assert hashlib.sha256(src).hexdigest() == DIGEST
    constant_only = set()
    for line in src.decode('ascii').splitlines():
        match = re.match(r'^<(\d+), \{([^}]+)\}, true, <(.*)>>',line)
        if match:
            vectors = re.findall(r'\[([^\]]+)\]',match[3])
            if vectors and all(len(set(v.replace(' ','').split(','))) == 1 for v in vectors):
                constant_only.add(canonical(tuple(map(int,match[2].split(',')))))
    catalog_src = Path(sys.argv[2]).read_bytes()
    assert hashlib.sha256(catalog_src).hexdigest() == CATALOG_DIGEST
    forms = [tuple(map(int,row[:2])) for row in csv.reader(catalog_src.decode().splitlines())]
    count = 0
    for f,g in itertools.combinations(forms,2):
        if square(f[0]*g[0]) or any(not endpoint_mask(f,m)&endpoint_mask(g,m) for m in PAIR_MODULI):
            continue
        gaps = []
        for j in range(18):
            a,b = f[0]*j+f[1],g[0]*j+g[1]
            if not square(a) and not square(b) and sf(a) != sf(b):
                gaps.append(j)
        assert any(canonical(s) in constant_only for s in itertools.combinations(gaps,5)), (f,g)
        count += 1
    assert count == 5149
    print('A published constant-only five-subset on each of',count,'remaining pairs.')
    for case in json.loads(Path(__file__).with_name('certificates.json').read_text()):
        choices = [v for v in itertools.combinations(case['missing'],5) if canonical(v) in constant_only]
        assert choices
        print(case['forms'],choices[0])


if __name__ == '__main__':
    main()
