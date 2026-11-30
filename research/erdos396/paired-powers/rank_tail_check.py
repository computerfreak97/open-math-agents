"""Exact inversion and independent numerical checks of the one-power rank tail."""
from fractions import Fraction
from math import comb, factorial
import mpmath as mp


def direct_simplex_moments(max_order):
    # The same count evaluated by integrating on successive integer s-strips,
    # using a fine positive convolution for the number of distinguished factors.
    import numpy as np
    mesh=320
    stop=48
    length=mesh*stop+1
    width=np.zeros(length)
    j=np.arange(mesh,length)
    # Midpoint weights attached to the right endpoint of each half-step mesh.
    width[j]=(1/(j+.5))
    cum=np.ones(length)
    answers=[]
    s=(np.arange(length)+.5)/mesh
    weight=np.where(s>=1,np.exp2(1-np.floor(s))/s/mesh,0)
    from scipy.signal import fftconvolve
    for r in range(1,max_order+1):
        cum=fftconvolve(cum,width)[:length]/r
        # y_i cell midpoints have total grid offset r/2.
        shifted=np.interp(np.arange(length)+.5-mesh-r/2,np.arange(length),cum,left=0.)
        answers.append(np.dot(shifted,weight))
    return answers


def harmonic_formula(r, rank=False, terms=35):
    h=mp.log(2)
    def mode(k):
        z=h+2j*mp.pi*k
        a=mp.e1(z)
        if rank:
            beta=mp.hyp1f1(r,r+2,-a)/(r*(r+1))
            return 2*a**(r+1)*beta/(z*factorial(r-1))
        return 2*a**(r+1)/(z*factorial(r+1))
    return mp.re(mode(0))+2*sum(mp.re(mode(k)) for k in range(1,terms+1))


def main():
    mp.mp.dps=45
    for r in range(1,15):
        for n in range(45):
            lhs=sum((-1)**j*comb(r+j-1,j)*comb(n,r+j)
                    for j in range(max(0,n-r+1)))
            assert lhs==int(n>=r)
    h=mp.log(2); I=mp.e1(h); mu=1/(2*h*I)
    print('I',mp.nstr(I,20),'tilted mean',mp.nstr(mu,20),
          'first-power constant',mp.nstr(2*I*mp.exp(-I)/h,20))
    outer=direct_simplex_moments(4)
    for r in (1,2,3,4,5,8,15,30,75):
        factorial_mean=harmonic_formula(r)
        tail=harmonic_formula(r,True)
        approx=2*mp.exp(-I)*I**(r+1)/(h*factorial(r+1))
        if r<=4:
            assert abs(outer[r-1]/float(factorial_mean)-1)<.003
        print('rank beyond',r,'factorial moment',mp.nstr(factorial_mean,12),
              'failure mean',mp.nstr(tail,12),'zero-mode leading ratio',mp.nstr(tail/approx,10))
    assert mp.mpf('.0217')<harmonic_formula(2,True)<mp.mpf('.0218')
    assert mp.mpf('.0019')<harmonic_formula(3,True)<mp.mpf('.0021')
    # Exact rational checks of the beta-integral algebra used in inversion.
    for r in range(1,25):
        for j in range(20):
            assert Fraction(comb(r+j-1,j),factorial(r+j+1)) == Fraction(1,factorial(r-1)*factorial(j)*(r+j)*(r+j+1))
    print('630 finite inversion identities, 480 beta factorial identities')


if __name__=='__main__':main()
