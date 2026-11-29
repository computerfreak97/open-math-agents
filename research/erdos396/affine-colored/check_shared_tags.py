"""Directed Dickman, logarithmic and Bonferroni bounds for 19 prescribed rows."""
from fractions import Fraction as F
from math import comb, factorial
from pathlib import Path
from runpy import run_path

prior=run_path(str(Path(__file__).resolve().parents[1]/'fixed-shift'/'check.py'))
logs, first_upper=prior['log_bounds'], prior['failure_upper']
MESH=2000
SCALE=10**150


def dickman_grid(u_max):
    # Right endpoints give the lower integral, left endpoints the upper.
    low,high=[SCALE]*(MESH+1),[SCALE]*(MESH+1)
    lsum,hsum=(MESH-1)*SCALE,MESH*SCALE
    for j in range(MESH+1,u_max*MESH+1):
        l=lsum//(j-1)
        h=(hsum+j-1)//j
        low.append(l)
        high.append(h)
        lsum+=l-low[j-MESH+1]
        hsum+=h-high[j-MESH]
    return low,high


def lower_on_three(y):
    # rho(y)=1-log(y)+integral log(t-1)/t. On 2<=t<=3 one has |f''|<=2.
    assert 2<=y<=3
    count=1024
    step=(y-2)/count
    total=1-logs(y)[1]
    for i in range(count):
        t=2+step*(F(1,2)+i)
        total+=step*logs(t-1)[0]/t
    return total-2*(y-2)**3/(24*count**2)


def first_lower(e):
    total=F()
    for j in range(1,100):
        ratio=min(e,F(1,j))*(j+1)
        if ratio>1:
            total+=logs(ratio)[0]/2**(j-1)
    return total


def shared_upper(u,hi):
    final=140
    # rho is decreasing and log-size mark density is constant within each band.
    theta=F(hi[(u-1)*MESH],SCALE)*F(1,2**(final-2)*final)
    for j in range(u,final):
        index=(MESH*u*(j-1))//j
        theta+=F(hi[index],SCALE)*logs(F(j+1,j))[1]/2**(j-1)
    return theta


def run():
    samples=[('.08',2,4,'.01778',11,'3.3e-20'),
             ('.09',2,4,'.0075',11,'3.7e-21'),
             ('.10',2,4,'.00562',12,'1.96e-23'),
             ('.105',3,5,'.00562',14,'5.7e-30'),
             ('.106',3,5,'.00133',14,'3.1e-32'),
             ('.107',3,5,'.00133',16,'3.3e-36'),
             ('.1074',3,5,'.000316',17,'2.25e-40'),
             ('.1075',3,5,'.000237',18,'1.3e-42'),
             ('.1076',3,5,'.0000422',19,'1.8e-47'),
             ('.10765',4,6,'.00010',20,'3.7e-53'),
             ('.10768',4,6,'.0000178',21,'1.3e-58'),
             ('.10769',4,6,'.0000133',23,'3.5e-63'),
             ('.107695',4,6,'.00000422',25,'5.1e-70')]
    lo,hi=dickman_grid(max(s[4] for s in samples))
    for cut,k,j,delta,u,claim in samples:
        cut,delta,claim=map(F,(cut,delta,claim))
        a=(1-delta)/(6*k)
        ell,ell_upper=logs(1/(1-delta))
        mass=ell**k/factorial(k)
        assert 2*(F(1,6)+3*cut)<1 and 2*F(1,6)+F(1,u)<1 and j<=6*k
        r=17*first_upper(cut)
        medium=F(1,3)-cut
        assert a*k+9*F(1,10)>1 and F(1,6*k)<F(1,10)<medium
        assert F(1,6)+medium+cut==F(1,2)
        r_lower=17*first_lower(cut)
        medium_lower=first_lower(medium)-first_upper(F(1,10))
        assert medium_lower>0
        union=r-r*r/2+r**3/6-medium_lower*r_lower/2+8*r**3/12
        margin=lower_on_three(3*(1-k*a))-first_upper(F(1,3))-F(k,2**(6*k-1))-union
        tail_factor=F(comb(j-1,k-1)*factorial(k),factorial(j))*ell_upper**(j-k)
        inner=F(lo[u*MESH],SCALE)*(margin-tail_factor)-shared_upper(u,hi)
        assert inner>0
        result=mass*inner/comb(j-1,k)
        assert result>claim, (float(cut),float(result),float(claim))
        for count in range(1001):
            assert comb(count,k)<=comb(j-1,k)+comb(j-1,k-1)*comb(count,j)
        print(float(cut),k,j,u,float(result))


if __name__=='__main__':
    run()
