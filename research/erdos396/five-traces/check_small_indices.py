"""Replay all 45 displayed obstructions, using PARI for deterministic primality."""
from pathlib import Path
from subprocess import run
import csv

c = 70020105129170771310930252
source = Path(__file__).with_name("obstructions.tsv")
with source.open() as stream:
    records = list(csv.DictReader(stream, delimiter="\t"))
cases = set()
primes = set()
for record in records:
    index = int(record["index"])
    j = int(record["center_position"])
    p = int(record["prime"])
    a = c-j
    previous, current = 2, a
    for _ in range(index):
        previous, current = current, a*current-previous
    n = j+previous
    demand = 0
    for shift in range(19):
        row = n-shift
        while row % p == 0:
            demand += 1
            row //= p
    supply = 0
    power = p
    while power <= 2*n:
        supply += 2*(n % power) >= power
        power *= p
    assert demand == int(record["demand"]) > supply == int(record["carry_count"])
    assert (index,j) not in cases
    cases.add((index,j))
    primes.add(p)
assert cases == {(t,j) for t in (2,3,4) for j in range(2,17)}
code = 'print([' + ','.join('isprime('+str(p)+')' for p in sorted(primes)) + '])\n'
result = run(['gp','-q','-f'],input=code,text=True,capture_output=True,check=True)
assert result.stdout.strip() == '[' + ', '.join('1' for _ in primes) + ']'
print(len(cases),"distinct trace choices checked;",len(primes),"primes certified by PARI")
