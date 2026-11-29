"""Replay the canonical seed factors, local digit lifts and two protected forms."""
from math import prod,isqrt
from pathlib import Path
from runpy import run_path

HERE=Path(__file__).resolve().parent
seed_info=run_path(str(HERE.parent/'positive-shift-obstructions'/'verify.py'))
SEED=seed_info['N']
ROWS=[dict(row) for row in seed_info['REFERENCE_FACTORS']]
ROWS.append({2:1,3:1,311:1,4817:1,7789946459403533897:1})
assert len(ROWS)==19 and all(prod(p**v for p,v in row.items())==SEED-j for j,row in enumerate(ROWS))
PRIMES=sorted({p for row in ROWS for p in row})
Q=2**61-1
# The Lucas-Lehmer criterion proves primality at the fixed auxiliary modulus.
t=4
for _ in range(59):
    t=(t*t-2)%Q
assert t==0 and Q not in PRIMES
K=Q*prod(p for p in PRIMES if p!=3)
if K%3==1:
    K*=2
assert K%3==2


def v_p(n,p):
    count=0
    while n and n%p==0:
        n//=p
        count+=1
    return count


def original_data(i,j):
    e=3**v_p(j-i,3)
    r=(j-i)//e
    def N(u):
        return i+u*(3*K*u+3*e-K*r)
    def derivative(u):
        return 6*K*u+3*e-K*r

    for pos in range(19):
        discriminant=(K*r-3*e)**2+12*K*(pos-i)
        assert (isqrt(discriminant)**2==discriminant)==(pos in (i,j))
    # A Hensel lift at each seed prime gives the same old digits plus
    # enough high (p-1) digits to pay twice the full nineteen-row demand.
    mod=1
    residue=0
    for p in PRIMES:
        demand=sum(row.get(p,0) for row in ROWS)
        low=1
        while low<=2*SEED:
            low*=p
        add=2*demand+1
        modulus=low*p**add
        target=SEED+low*(p**add-1)
        u=((target-i)*pow(derivative(0),-1,p))%p
        assert N(u)%p==target%p
        height=p
        while height<modulus:
            correction=((target-N(u))//height)*pow(derivative(u),-1,p)%p
            u+=height*correction
            height*=p
        assert N(u)%modulus==target%modulus
        assert all(v_p((N(u)-pos)%modulus,p)==row.get(p,0)
                   for pos,row in enumerate(ROWS))
        carries=sum(2*(target%p**s)>=p**s for s in range(1,
                    (modulus.bit_length()+1)) if p**s<=modulus)
        assert carries>=2*demand
        residue+=mod*((u-residue)*pow(mod,-1,modulus)%modulus)
        mod*=modulus
    assert all((N(x)-(i+e*r))==(3*x-r)*(K*x+e) for x in (0,1,2,17,SEED))
    return e,r,mod.bit_length()


if __name__=='__main__':
    print('seed primes',len(PRIMES),'coefficient bits',K.bit_length(),'verified prime auxiliary',Q)
    for pair in [(0,18),(1,18),(9,18),(15,18),(17,18)]:
        print('prescribed pair',pair,'e,r,CRT bits',original_data(*pair))
