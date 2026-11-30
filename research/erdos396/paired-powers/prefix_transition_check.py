"""Negative-binomial ordered inversion intensities and critical constants."""
from math import comb, factorial, gamma, log, pi, sqrt
import numpy as np
from scipy.special import gammaln


def stopping_law(b):
    # m is the number of tosses at the b-th head; T_b+1 is the size cutoff.
    m=np.arange(b, int(2*b+15*sqrt(2*b)+100))
    lp=gammaln(m)-gammaln(b)-gammaln(m-b+1)-m*log(2)
    probability=np.exp(lp)
    assert abs(sum(probability)-1)<3e-10
    return np.log(m+1),probability


def interval_moment(values, prob, k):
    # After centering at the common cutoff, all terms are O(b^(-k/2)).
    x=values
    pre=[np.cumsum(prob*x**j) for j in range(k+1)]
    return sum(prob*sum((-1)**j*comb(k,j)*x**(k-j)*pre[j]
                        for j in range(k+1)))/factorial(k)


def main():
    for b in (1,9,100,1000,10000):
        v,p=stopping_law(b)
        center=v-log(2*b)
        initial=float(sum(p*abs(center)))
        ratios=[]
        for k in (2,3,4):
            pred=2**(k-1)*gamma((k+1)/2)/(sqrt(pi)*factorial(k))
            risk=interval_moment(center,p,k)
            if k==2:
                var=sum(p*(v-sum(p*v))**2)
                assert abs(risk-var/2)<1e-10
            ratios.append(round(risk*(2*b)**(k/2)/pred,8))
        print('b',b,'signed cutoff risk',initial,
              'sqrt(b) scaled',initial*sqrt(b),'inversion ratios',ratios)
    assert max(abs(x-1) for x in ratios)<.001
    assert abs(initial*sqrt(b)-1/sqrt(pi))<.0001
    for k in range(2,8):
        c=2**(k-1)*gamma((k+1)/2)/(sqrt(pi)*factorial(k))
        print('pattern size',k,'(2b) scale constant',c)


if __name__=='__main__':main()
