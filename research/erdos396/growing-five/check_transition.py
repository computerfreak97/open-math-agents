"""Replay the shear, inverse coordinate and unique residue on small exact forms."""
from math import gcd
from itertools import product

def verify():
    total=0
    for u,v,w in [(1,0,-2),(2,1,-1),(-2,2,1)]:
        for c,f in product(range(2,25),range(-24,25)):
            m=u*c*c+2*v*c*f+w*f*f
            if m<=1 or gcd(c,f)!=1: continue
            for A in range(2,18):
                if gcd(A,m)!=1: continue
                j=next(j for j in range(A) if gcd(f+j*c,A)==1)
                U,V=u-2*v*j+w*j*j,v-w*j
                F=f+j*c
                assert m==U*c*c+2*V*c*F+w*F*F
                z=pow(F,-1,c*A)
                assert (z*F-1)%(c*A)==0
                for b0 in range(A):
                    l=(b0-V-z*c*U)*pow(m,-1,A)%A
                    a=z+c*l
                    assert (a*f-1)%c==0
                    b=(a*f-1)//c
                    t=u*a*c+v*(a*f+b*c)+w*b*f
                    assert c*t == a*m-v*c-w*f == a*m-V*c-w*F
                    assert t%A==b0
                    assert (t*t-(v*v-u*w))%m==0
                    total+=1
    print(total,'fixed-form and growing-progression inverse identities passed')

if __name__=='__main__': verify()
