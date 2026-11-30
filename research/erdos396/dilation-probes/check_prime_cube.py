"""Numerical audit of the finite completing sums in the prime-cube lemma."""
from math import gcd, sqrt
import numpy as np

frequencies=0
for prime in (7,11,13,17,19):
    modulus=prime**3
    for shift1,shift2 in ((1,2),(2,2),(1,prime-1),(3,5)):
        offsets=(0,shift1,shift2,shift1+shift2)
        signs=(1,-1,-1,1)
        phase=np.zeros(modulus,dtype=complex)
        critical={}
        for x in range(modulus):
            if any((x+z)%prime==0 for z in offsets):
                continue
            inv=[pow(x+z,-1,modulus) for z in offsets]
            exponent=sum(w*(k+2*prime**2*k**3) for w,k in zip(signs,inv))%modulus
            phase[x]=np.exp(2j*np.pi*exponent/modulus)
            if x<prime:
                slope=sum(-w*k*k for w,k in zip(signs,inv))%prime
                second=sum(2*w*k**3 for w,k in zip(signs,inv))%prime
                critical.setdefault((-slope)%prime,[]).append(second)
        sums=np.abs(modulus*np.fft.ifft(phase))
        for freq,value in enumerate(sums):
            derivatives=critical.get(freq%prime,[])
            bound=sum(prime**2 if d==0 else prime*sqrt(prime) for d in derivatives)
            assert value<bound+1e-6,(prime,freq,value,bound)
            frequencies+=1
print(frequencies,'prime-cube completion frequencies, including repeated and opposite shifts')
