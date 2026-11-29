"""Replay a simultaneous minorant for the low and supercritical prime bands."""
import json
import math
import subprocess
import sys
import tempfile
from fractions import Fraction as F
from pathlib import Path

root = Path(__file__).resolve().parent

def log_bounds(z):
    u=(z-1)/(z+1)
    low=2*sum(u**(2*j+1)/(2*j+1) for j in range(18))
    return low,low+2*u**37/(37*(1-u*u))

def intensity(b):
    low=high=F(0)
    for r in range(1,95):
        z=min(b,F(1,r+1))*(r+2)
        if z>1:
            lo,hi=log_bounds(z)
            low+=19*lo/2**r
            high+=19*hi/2**r
    return low,high+F(19,2**94)

def check(data,exe):
    cuts=list(map(F,data['bands']))
    high_top=cuts[-1]
    assert len(cuts)==6 and 0<cuts[0]<cuts[1]<cuts[2]<cuts[3]<cuts[4]<F(1,2)<high_top<=F(17,33)
    terms=data['co']
    scale=data['scale']
    denominator=math.lcm(50,2,*(q.denominator for q in cuts[:-1]))
    cap=int(F('19.02')*denominator)
    weights=[int(q*denominator) for q in cuts[:4]+[F(1,2)]]
    maxabs=sum(abs(h)*math.prod(math.comb(cap//g+10,k) for g,k in zip(weights,e)) for e,h in terms)
    assert maxabs < 2**124
    high_pair=[0,0,0,0,2]
    for e,h in terms:
        assert len(e)==5 and all(isinstance(k,int) and k>=0 for k in e) and isinstance(h,int)
        assert e==high_pair or sum(k*q for k,q in zip(e,cuts[1:]))<1
    maxcost=max(sum(k*q for k,q in zip(e,cuts[1:])) for e,h in terms if e!=high_pair)
    signal=' '.join(map(str,[cap]+weights+[len(terms),scale]))+'\n'
    signal+='\n'.join(' '.join(map(str,e+[h])) for e,h in terms)+'\n'
    violation,states,*witness=map(int,subprocess.check_output([str(exe)],input=signal,text=True).split())
    cumulative=list(map(intensity,cuts[:-1]))
    bands=[(hi[0]-lo[1],hi[1]-lo[0]) for lo,hi in zip(cumulative,cumulative[1:])]
    logs=log_bounds(2*high_top)
    bands.append(tuple(19*x for x in logs))
    bound=-cumulative[0][1]-F(violation,scale)
    for e,h in terms:
        term=F(h,scale)
        if e==high_pair:
            term*=math.comb(19,2)*logs[h<0]**2
        else:
            for k,pair in zip(e,bands):
                term*=pair[h<0]**k/math.factorial(k)
        bound+=term
    print('low',cuts[-2],'high',high_top,'states',states,'violation',violation,'max mixed cost',maxcost,'lower',float(bound),flush=True)
    return dict(states=states,maxViolation=violation,maxBudget=str(maxcost),maxInteger=str(maxabs),lower=float(bound))

if __name__=='__main__':
    with tempfile.TemporaryDirectory() as tmp:
        exe=Path(tmp)/'verify'
        subprocess.run(['c++','-std=c++17','-O3',str(root/'verify.cpp'),'-o',str(exe)],check=True)
        if len(sys.argv)>1:
            for filename in sys.argv[1:]:
                path=Path(filename)
                source=json.loads(path.read_text())
                scale=10**8
                data={'bands':source['bands'],'scale':scale,'co':[(e,math.floor(c*scale)) for e,c in source['co']]}
                data.update(check(data,exe))
                if data['lower']>0:
                    out=root/('certificate-'+str(int(F(data['bands'][-2])*10000))+'.json')
                    out.write_text(json.dumps(data,indent=1)+'\n')
        else:
            for path in sorted(root.glob('certificate-*.json')):
                data=json.loads(path.read_text())
                assert all(data[key]==value for key,value in check(data,exe).items())
