"""Construct the fixed descending-window seed progression and verify its carries."""
from pathlib import Path
from runpy import run_path
root=Path(__file__).resolve().parent
source=run_path(str(root.parent/'prescribed-pair'/'check_pair.py'))
seed,rows,primes=source['SEED'],source['ROWS'],source['PRIMES']
M=1
residue=0
allcuts=[]
for p in primes:
    width=1
    while width<=2*seed:width*=p
    demand=sum(row.get(p,0) for row in rows)
    L=2*demand
    modulus=width*p**L
    chosen=seed+width*(p**L-1)
    residue+=M*((chosen-residue)*pow(M,-1,modulus)%modulus)
    M*=modulus
    allcuts.append((p,width,modulus,demand))
for p,width,modulus,demand in allcuts:
    assert 2*seed<width<=modulus and residue%width==seed
    for j,row in enumerate(rows):
        e=row.get(p,0)
        assert (residue-j)%p**e==0 and (residue-j)%p**(e+1)!=0
    d=p
    while d<=width:
        assert (2*(residue%d)>=d)==(2*(seed%d)>=d)
        d*=p
    extra=0
    while d<=modulus:
        assert 2*(residue%d)>=d
        extra+=1
        d*=p
    assert extra==2*demand
print("seed",seed,"rows",len(rows),"primes",len(primes),"modulus bits",M.bit_length())
