"""Fixed-class rational Taylor residues for Doyle-Hyde's degree-nine map."""
from functools import cache
from fractions import Fraction as Q
from math import comb,gcd
import numpy as np
D=181440
poly=[0,16293888,-22905396,12465368,-3443769,540561,-50274,2742,-81,1]
units=np.array([x for x in range(1,D) if gcd(x,D)==1],dtype=np.int64)
invpowers={j:np.array([pow(int(x),-j,D)for x in units],dtype=np.int64) for j in range(2,10)}
@cache
def logup(r):
    t=(r-1)/(r+1)
    s=sum(2*t**(2*j+1)/(2*j+1) for j in range(13))
    return s+2*t**27/(27*(1-t*t))
def old(i,c):
    a=[sum(co*comb(j,h)*i**(j-h)for j,co in enumerate(poly) if j>=h)for h in range(10)]
    data=[]
    for j in range(2,10):
        h=max(h for h in range(j) if a[h])
        last=sum(a[z]*(c-i)**z for z in range(j,10))%D
        vals=invpowers[j]*last%D
        pays=(2*vals>D) | ((2*vals==D) & (a[h]>0)) | ((vals==0) & (a[h]<0))
        data.append((Q(h,j),pays))
    bottom=Q(9,117)
    stops=sorted({bottom,Q(1),*(t for t,v in data if t>bottom),*(Q(9,j)for j in range(10,117))})
    out=Q(2,2**108)
    memo={}
    for lo,hi in zip(stops,stops[1:]):
        beta=(lo+hi)/2
        frozen=tuple(j for j,(t,v) in enumerate(data)if t<beta)
        if frozen not in memo:
            missed=np.ones(len(units),dtype=bool)
            for j in frozen:missed &= ~data[j][1]
            memo[frozen]=int(missed.sum())
        u=8-len(frozen)+int(9/beta)-9
        out+=Q(memo[frozen],len(units)*2**u)*logup(hi/lo)
    return out
def run(c,labels=19):
    olds=[old(i,c)for i in range(19)]
    new=labels*Q(1,256)*(sum(logup(Q(j+1,j))*Q(1,2**(j-9))for j in range(9,117))+Q(2,2**108))
    print(c,float(1-sum(olds)-new),float(sum(olds)),float(new),[round(float(a),5)for a in olds],flush=True)
    return 1-sum(olds)-new
if __name__=='__main__':
    assert run(-1)>Q("0.97296963")
    assert run(76544)>Q("0.96940809")
    assert run(76544,21)>Q("0.96789662")
