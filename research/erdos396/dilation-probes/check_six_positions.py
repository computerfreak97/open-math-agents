"""Check the six-site quartic budget and the signed extensions at fixed sparse sites."""
from fractions import Fraction
from math import gcd, isqrt
from pathlib import Path
from runpy import run_path

from sympy import Poly, factor_list, rem, symbols

F = Fraction
D = 3200
C = 221
v = 11
t = symbols("t")
numerator = (t*t-C)**2-400
units = [p for p in range(D) if gcd(p,D)==1]
log_bounds = run_path(str(Path(__file__).resolve().parents[1]/"fixed-shift"/"check.py"))["log_bounds"]


def upper(a,b):
    return log_bounds(F(a,b))[1]


def signed_counts(root):
    active = units
    shift = 0
    counts = []
    for degree,coeff in enumerate((4*root*(root*root-C), 6*root*root-2*C, 4*root),1):
        shift += coeff*(v-root)**degree
        active = [p for p in active if not passed(-shift*pow(p,-degree-1,D)%D, coeff)]
        counts.append(len(active))
    return counts


def passed(residue,coeff):
    return 2*residue>D or 2*residue==D and coeff>0 or residue==0 and coeff<0


sites = {0,3,6,10,15,21}
labels = {1:0,2:0,4:0}
for j in range(22):
    for f,e in factor_list(numerator-D*j)[1]:
        deg = Poly(f,t).degree()
        assert e==1
        if j not in sites:
            labels[deg] += 1
        if deg in (2,4):
            for order in (1,3) if deg==2 else (1,2,3):
                assert t in rem(numerator.diff(t,order),f,t).free_symbols
assert labels == {1:0,2:2,4:15}
assert (numerator-21*D-(t*t-481)*(t*t+39)).expand()==0
S = sum((upper(k+2,k+1)/2**k for k in range(7,150)),F(1,2**149))
Q = S+upper(8,7)/64+upper(7,6)/32+upper(6,5)/8+upper(5,4)/4
U = 10*S+5*Q+F(5,2)*(upper(8,7)/32+upper(7,6)/16)+F(5,4)*upper(9,8)/4+F(3,4)*(upper(16,15)/2+upper(5,4))
assert 1-U-2*Q>F(".110266")
print("Six complete at 0,3,6,10,15,21:",float(1-U-2*Q))
for beta,lower in ((F(3,5),F(".02038")),(F(31,50),F(".00296")),(F(623,1000),F(".000402"))):
    per_label=S+upper(8,7)/64+log_bounds(7*beta/4)[1]/32
    margin=1-U-2*Q-17*per_label
    assert margin>lower
    print("All 22 through N^",str(beta/4),"margin",float(margin))
for r in (39,71,111,151,3239,6439):
    a,mod=divmod(r*r-C,20)
    j,res=divmod(a*a-1,8)
    assert mod==res==0 and a%4==1 and C-20*a<0
    assert (numerator-j*D-(t-r)*(t+r)*(t*t-C+20*a)).expand()==0
    assert signed_counts(r)==signed_counts(-r)==[0,0,0]
    print("root",r,"extra site",j)
assert 1-U-2*Q-(Q+2*S)>F(".01975")
assert 1-U-3*(Q+2*S)>F(".01305")
print("Seven / eight complete:",float(1-U-2*Q-(Q+2*S)),float(1-U-3*(Q+2*S)))
