"""Exact input absorption at incoming position 18 for all six supplied shapes."""
from collections import Counter
from math import prod,gcd,isqrt
from pathlib import Path
from runpy import run_path
data=run_path(str(Path(__file__).resolve().parent.parent/'positive-shift-obstructions'/'verify.py'))
n=data['N']
rows=[dict(f) for f in data['REFERENCE_FACTORS']]+[{2:1,3:1,311:1,4817:1,7789946459403533897:1}]
v=Counter()
for i,fs in enumerate(rows):
    assert prod(p**e for p,e in fs.items())==n-i
    v.update(fs)
W=prod(n-i for i in range(19))
shapes=[(264,17,0,215),(264,23,3,221),(264,29,1,95),
        (840,43,5,727),(840,19,1,751),(840,11,4,739)]
def valuation(x,p):
    s=0
    while x%p==0:s+=1;x//=p
    return s
for M,r,j,x0 in shapes:
    a=isqrt(r*r+M*(18-j))
    assert a*a==r*r+M*(18-j)
    t=0
    A=1
    for p,vp in sorted(v.items()):
        pm=p**valuation(M,p)
        target=next(ar for ar in [a,-a] if (ar-x0)%pm==0)
        e=5*vp;s=valuation(2*a,p)
        assert e>2*s
        q=p**(e-s+1)
        root= ((target-x0)//pm)*pow(M//pm,-1,q)%q
        residue=(root+p**(e-s))%q
        t+=A*((residue-t)*pow(A,-1,q)%q)
        A*=q
    for z in [0,1,37]:
        x=x0+M*(t+A*z)
        output=(x*x-r*r)//M+j
        assert (x*x-r*r)%M==0
        assert (output-18)%W**5==0 and gcd((output-18)//W**5,W)==1
    print("shape",(M,r,j,x0),"incoming root",a,"old primes",len(v),"stride bits",A.bit_length())
