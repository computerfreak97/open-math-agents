"""Rational interval certificate for the one-site projection and its window estimate."""
from fractions import Fraction as F
from functools import cache
from math import ceil, floor
from sys import argv

precision = 10**19
grid = int(argv[1]) if len(argv)>1 else 65536

@cache
def log_bounds(z):
    z=F(z)
    assert 1<=z<=2
    r=(z-1)/(z+1)
    j=22 if r>F(1,10) else 8
    total=2*sum(r**(2*i+1)/(2*i+1) for i in range(j))
    rem=2*r**(2*j+1)/((2*j+1)*(1-r*r))
    return floor(precision*total),ceil(precision*(total+rem))

@cache
def rho_bounds(t):
    t=F(t)
    if t>=F(1,2):return precision,precision
    a,b=log_bounds(2*(1-t))
    return precision-b,precision-a

a=0
b=0
convolution=[0]*(grid//2+2)
for d in range(2,40):
    lo,hi=F(1,d+1),F(1,d)
    pt=[lo,*[F(i,grid) for i in range(floor(lo*grid)+1,ceil(hi*grid))],hi]
    f=F(1,2**(d-1))
    for l,r in zip(pt,pt[1:]):
        small,big=log_bounds(r/l)
        gl=F(3,2)*l+F(2,25)
        gr=F(3,2)*r+F(2,25)
        a+=floor(small*f*gl*rho_bounds(l)[0]/precision)
        b+=ceil(big*f*gr**2*(1-f+f*F(rho_bounds(r)[1],precision)))
        convolution[ceil(r*grid)]+=ceil(big*f*gr)
# Squaring the packed integer gives the exact nonnegative convolution.
width=max(1,((len(convolution)*max(convolution)**2).bit_length()+7)//8)
packed=int.from_bytes(b''.join(c.to_bytes(width,'little') for c in convolution),'little')
squared=(packed*packed).to_bytes(2*len(convolution)*width,'little')
total=0
for i in range(2*len(convolution)-1):
    coeff=int.from_bytes(squared[i*width:(i+1)*width],'little')
    total+=coeff*rho_bounds(F(i,grid))[1]
c=ceil(F(total,precision**2))
loss=F(rho_bounds(0)[1]-2*a+b+c,precision)
strength=1/loss-1
bound=1/(1+19*strength)
print('grid',grid,'rigorous loss upper',loss,'strength lower',float(strength))
print('width 19 upper',bound,float(bound))
if grid>=65536:
    assert bound<F('0.009529')
