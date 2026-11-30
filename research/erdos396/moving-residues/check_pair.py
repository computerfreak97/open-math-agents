"""Outward bounds for complete rows on the two weighted progressions."""
from fractions import Fraction as F
from math import comb,factorial
from pathlib import Path
from runpy import run_path

root=Path(__file__).resolve().parents[1]
bounds=run_path(str(root/'affine-colored'/'check_shared_tags.py'))
T=bounds['first_upper']
log=bounds['logs']

def pair(width,e):
    k=32
    slack=F(1,100000)
    b=(1-e-slack)/(2*k)
    a=b-F(1,10**7)
    assert 2*k*b+e<1 and 2*k*b+b<1 and k*b<F(1,2)
    local=F(k,2**(int(1/b)-1))
    loss=T(F(1,2))+log(2*(1-k*a))[1]+local
    margin=1-2*loss-(width-2)*T(e)
    lam=log(b/a)[0]**k/factorial(k)
    K=comb(int(1/a)+1,k)
    raw=margin*lam**2/K**2
    print('two',width,e,'normalized >',float(margin),'unweighted > 10^',len(str(raw.numerator))-len(str(raw.denominator))-1)
    return margin

def single(width,e):
    k=32
    slack=F(1,100000)
    b=(1-e-slack)/k
    a=b-F(1,10**7)
    assert e<1-k*b
    loss=T(1-k*a)+F(k,2**(int(1/b)-1))
    margin=1-loss-(width-1)*T(e)
    print('one',width,e,'normalized >',float(margin))
    return margin

if __name__=='__main__':
    for w,e,m in [(19,'.14','.034'),(19,'.145','.009'),(19,'.147','.001'),
                  (19,'.14725','.0001'),(3,'.18','.008'),(3,'.185','.0001'),
                  (5,'.174','.00005'),(10,'.159','.001'),(50,'.13','.0001')]:
        assert pair(w,F(e))>F(m)
    for e in ('.25','.254','.25475','.2548'):
        assert single(19,F(e))>0

def explicit(k,left,right,e,count,claim):
    a,b,e=map(F,(left,right,e))
    assert count*k*b+e<1
    if count==2:
        assert (2*k+1)*b<1
        local=T(F(1,2))+log(2*(1-k*a))[1]
    else:
        local=T(1-k*a)
    margin=1-count*(local+F(k,2**(int(1/b)-1)))-(19-count)*T(e)
    lam=log(b/a)[0]**k/factorial(k)
    cap=comb(int(1/a)+1,k)
    assert margin>0
    result=margin*(lam/cap)**count
    assert result>F(claim),(e,float(result),claim)
    print('ordinary',count,e,k,a,b,'>',claim)

if __name__=='__main__':
    explicit(4,'.1055574','.1093748','.125',2,'5e-22')
    explicit(5,'.0847236','.0859998','.14',2,'1e-31')
    explicit(5,'.0853687','.0854998','.145',2,'1e-42')
    explicit(7,'.0608874','.0609285','.147',2,'2e-65')
    explicit(8,'.05329512','.05329681','.14725',2,'1e-97')
    explicit(2,'.238268','.25','.20',1,'2e-6')
    explicit(5,'.1329086','.1428571','.24',1,'7e-12')
    explicit(6,'.1180852','.1249998','.25',1,'2e-15')
    explicit(9,'.0817743','.0828887','.254',1,'5e-29')
    explicit(14,'.0532235','.0532285','.2548',1,'1e-77')
