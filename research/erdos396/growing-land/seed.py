"""Exact Land parameter congruences for the supplied width-18 witness enlarged to 19."""
from collections import Counter
from math import prod,gcd
from pathlib import Path
from runpy import run_path
data=run_path(str(Path(__file__).resolve().parent.parent/'positive-shift-obstructions'/'verify.py'))
n=data['N']
rows=[dict(r) for r in data['REFERENCE_FACTORS']]
rows.append({2:1,3:1,311:1,4817:1,7789946459403533897:1})
profile=Counter()
for i,r in enumerate(rows):
    assert prod(p**e for p,e in r.items())==n-i
    profile.update(r)
def lift(b):
    t=0
    M=1
    for p,v in sorted(profile.items()):
        e=b*v
        a,h=(15,7) if 15%p else (28,13)
        q=p**(e+int(p!=2))
        target=(p**(e-int(p==2))-h)*pow(a,-1,q)%q
        t+=M*((target-t)*pow(M,-1,q)%q)
        M*=q
    W=prod(n-i for i in range(19))
    assert M<=W**(2*b)
    for z in [0,1,37,1001]:
        u=t+M*z
        f=840*u*u+782*u+182
        assert f%W**b==0 and gcd(f//W**b,W)==1
        assert (1680*u+782)**2==3360*f+4
    print("input",n,"primes",len(profile),"b",b,"M bits",M.bit_length(),"t bits",t.bit_length())
for b in [1,2,3]:lift(b)
