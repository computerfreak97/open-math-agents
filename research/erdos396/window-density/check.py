"""Rational enclosure of the three-statistic Cantelli constant."""
from fractions import Fraction as F
from math import ceil, floor
scale=10**20

def bounds_log(z):
    r=(z-1)/(z+1)
    low=2*sum(r**(2*j+1)/(2*j+1) for j in range(12))
    return F(floor(low*scale),scale), F(ceil((low+2*r**25/(25*(1-r*r)))*scale),scale)

lower=[F(0)]*3
upper=lower.copy()
for d in range(2,80):
    x,y=F(1,d+1),F(1,d)
    logs=bounds_log(y/x)
    terms=[logs,(y-x,y-x),((y*y-x*x)/2,)*2]
    for i,(lo,hi) in enumerate(terms):
        lower[i]+=lo/2**(d-1);upper[i]+=hi/2**(d-1)
for i in range(3):
    upper[i]+=F(1,2**78)
a_lo=F(1,2)+lower[1]; a_hi=F(1,2)+upper[1]
u_lo=F(1,8)-upper[2];u_hi=F(1,8)-lower[2]
m_lo,m_hi=lower[0],upper[0]
b=F(23,45);h=b-F(1,2); L_lo,L_hi=bounds_log(2*b)
k_lo=(h-L_hi/2)/2;k_hi=(h-L_lo/2)/2
minus_j_lo=F(0);minus_j_hi=F(0)
mesh=1024
for i in range(mesh):
    s=F(1,2)+h*i/mesh;t=s+h/mesh
    lo=bounds_log(1/(2*(1-s)))[0]/t
    hi=bounds_log(1/(2*(1-t)))[1]/s
    minus_j_lo+=F(floor(scale*lo*h/(2*mesh)),scale)
    minus_j_hi+=F(ceil(scale*hi*h/(2*mesh)),scale)
assert min(a_lo,u_lo,m_lo,k_lo,minus_j_lo)>0
schur_lo=L_lo*(1-L_hi)-k_hi**2/u_lo-minus_j_hi**2/m_lo
schur_hi=L_hi*(1-L_lo)-k_lo**2/u_hi-minus_j_lo**2/m_hi
gap_lo=L_lo-a_hi*k_hi/u_lo+minus_j_lo
gap_hi=L_hi-a_lo*k_lo/u_hi+minus_j_hi
assert schur_lo>0 and gap_lo>0
C_lo=a_lo*a_lo/u_hi+m_lo+gap_lo**2/schur_hi
C_hi=a_hi*a_hi/u_lo+m_hi+gap_hi**2/schur_lo
assert C_lo>F(492399,100000)
assert 1/(1+19*C_lo)<F(10576,10**6)
print("Constant enclosed in",float(C_lo),float(C_hi))
print("w=19 upper bound",float(1/(1+19*C_lo)))
