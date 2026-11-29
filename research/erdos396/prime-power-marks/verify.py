"""Verify the whole finite minorant by integer arithmetic and rational log bounds."""
import json,subprocess,tempfile
from fractions import Fraction as F
from math import comb,factorial,lcm,prod
from pathlib import Path
root=Path(__file__).resolve().parent
def logbounds(z):
    u=(z-1)/(z+1)
    low=2*sum(u**(2*j+1)/(2*j+1) for j in range(18))
    return low,low+2*u**37/(37*(1-u*u))
def intensity(b):
    low=high=F(0)
    for r in range(1,95):
        z=min(b,F(1,r+1))*(r+2)
        if z>1:
            lo,hi=logbounds(z)
            low+=19*lo/2**r;high+=19*hi/2**r
    return low,high+F(19,2**94)
def check(path,exe):
    data=json.loads(path.read_text())
    cuts=list(map(F,data['bands'])); terms=data['co'];scale=data['scale']
    denominator=lcm(50,*(q.denominator for q in cuts))
    cap=int(F('19.02')*denominator)
    weights=[int(q*denominator) for q in cuts[:-1]]
    maxabs=sum(abs(h)*prod(comb(cap//g+10,k)for g,k in zip(weights,e))for e,h in terms)
    assert maxabs<2**124 and maxabs==int(data['maxInteger'])
    maxbudget=max(sum(k*q for k,q in zip(e,cuts[1:]))for e,h in terms if h)
    assert maxbudget==F(data['maxBudget'])<1
    # A dummy coordinate of weight greater than the cap is identically zero.
    pad=5-len(weights);padded=[cap+1]*pad+weights
    signal=' '.join(map(str,[cap]+padded+[len(terms),scale]))+'\n'
    signal+='\n'.join(' '.join(map(str,[0]*pad+e+[h]))for e,h in terms)+'\n'
    violation,states,*witness=map(int,subprocess.check_output([str(exe)],input=signal,text=True).split())
    assert states==data['states'] and violation==data['maxViolation']
    cumulative=list(map(intensity,cuts))
    bands=[(hi[0]-lo[1],hi[1]-lo[0])for lo,hi in zip(cumulative,cumulative[1:])]
    bound=-cumulative[0][1]-F(violation,scale)
    for e,h in terms:
        term=F(h,scale)
        for k,pair in zip(e,bands):
            term*=pair[h<0]**k/factorial(k)
        bound+=term
    assert abs(float(bound)-data['lower'])<1e-14
    print(path.name,"exponent",cuts[-1],"states",states,"integer violation",violation,
          "maximum mixed modulus exponent",maxbudget,"lower fraction",float(bound))
if __name__=='__main__':
    with tempfile.TemporaryDirectory() as tmp:
        exe=Path(tmp)/'verify'
        subprocess.run(['c++','-std=c++17','-O3',str(root/'verify.cpp'),'-o',str(exe)],check=True)
        for path in sorted(root.glob('certificate-*.json')):check(path,exe)
