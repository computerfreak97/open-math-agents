"""Replay the 286 2-descent bounds and the surviving masks (PARI/GP)."""
from itertools import combinations
from math import isqrt
from pathlib import Path
import argparse
import json
import subprocess

HERE = Path(__file__).resolve().parent
OFFSETS = [j for j in range(19) if 24*j-23 < 0 or isqrt(24*j-23)**2 != 24*j-23]
TRIPLES = list(combinations(sorted([0] + [24*j-23 for j in OFFSETS]), 3))


def compute():
    commands = ['default(nbthreads,1);default(parisizemax,600000000);']
    for e, f, g in TRIPLES:
        a, b = f-e, g-e
        commands.append(f'E=ellinit([0,{-a-b},0,{a*b},0]);r=ellrank(E);s=elltors(E);'
                        f'print([{e},{f},{g},r[1],r[2],s[1]])')
    result = subprocess.run(['gp', '-q', '-f'], input='\n'.join(commands)+'\n',
                            capture_output=True, text=True, check=True)
    return [json.loads(line) for line in result.stdout.splitlines()]


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--recompute', action='store_true')
    options = parser.parse_args()
    data = json.loads((HERE/'rank-data.json').read_text())
    assert [tuple(row[:3]) for row in data] == TRIPLES
    if options.recompute:
        values = compute()
        # Lower bounds may change with the search; the exclusions only use upper bounds and torsion.
        assert [row[4:] for row in values] == [row[4:] for row in data]
    excluded = {frozenset(row[:3]) for row in data if row[4] == 0 and row[5] == 4}
    assert len(excluded) == 116
    for k in (3, 4, 5):
        survive = []
        for other in combinations([j for j in OFFSETS if j != 18], k-1):
            slots = (*other,18)
            values = [0] + [24*j-23 for j in slots]
            if all(frozenset(triple) not in excluded for triple in combinations(values, 3)):
                survive.append(slots)
        print(k, 'new rows:', len(survive), 'survive rank-zero tests', survive if k >= 4 else '')
        if k == 4:
            assert survive == [(4,12,17,18),(12,14,17,18)]
        if k == 5:
            assert not survive


if __name__ == '__main__':
    main()
