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
            low+=18*lo/2**r;high+=18*hi/2**r
    return low,high+F(18,2**94)
def dickman_lower(u):
    # Right Riemann sums for x rho(x)=integral from x-1 to x of rho(t).
    mesh,unit=5000,10**250
    values=[unit]*(mesh+1)
    window_sum=(mesh-1)*unit
    for j in range(mesh+1,u*mesh+1):
        z=window_sum//(j-1)
        values.append(z)
        window_sum+=z-values[j-mesh+1]
    return F(values[-1],unit)
def check(path,exe):
    data=json.loads(path.read_text())
    cuts=list(map(F,data['bands'])); terms=data['co'];scale=data['scale']
    denominator=lcm(50,*(q.denominator for q in cuts))
    cap=int(F('18.02')*denominator)
    weights=[int(q*denominator) for q in cuts[:-1]]
    maxabs=sum(abs(h)*prod(comb(cap//g+10,k)for g,k in zip(weights,e))for e,h in terms)
    assert maxabs<2**124 and maxabs==int(data['maxInteger'])
    maxbudget=max(sum(k*q for k,q in zip(e,cuts[1:]))for e,h in terms if h)
    assert maxbudget==F(data['maxBudget'])<F(1,2)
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
    claims = {F('0.258'):(10,F('3.3e-13')), F('0.26'):(12,F('4.13e-17')),
              F('0.261'):(12,F('3.46e-17')), F('0.2615'):(16,F('6.92e-26'))}
    u,minimum=claims[cuts[-1]]
    absolute=(bound-F(u+1,2**(u-1)))*dickman_lower(u)
    assert absolute>minimum
    print(path.name,"exponent",cuts[-1],"states",states,"integer violation",violation,
          "maximum mixed modulus exponent",maxbudget,"lower fraction",float(bound),"unconditioned first-power lower",float(absolute))
if __name__=='__main__':
    with tempfile.TemporaryDirectory() as tmp:
        exe=Path(tmp)/'verify'
        subprocess.run(['c++','-std=c++17','-O3',str(root.parent/'prime-power-marks'/'verify.cpp'),'-o',str(exe)],check=True)
        for path in sorted(root.glob('certificate-*.json')):check(path,exe)
