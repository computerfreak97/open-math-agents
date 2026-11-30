"""Outward rational losses for the extra independent digit at real quadratic roots."""
from fractions import Fraction as F
from pathlib import Path
from runpy import run_path

bounds=run_path(str(Path(__file__).resolve().parents[1]/"fixed-shift"/"check.py"))["log_bounds"]

def hi(a,b):
    return bounds(F(a,b))[1]

def lo(a,b):
    return bounds(F(a,b))[0]

S=sum((hi(k+2,k+1)/2**k for k in range(7,150)),F(1,2**149))
h0=S+hi(8,7)/64+hi(7,6)/32
Q=h0+hi(6,5)/16+hi(5,4)/8
linear=6*S+2*(hi(8,7)/32+hi(7,6)/16)+hi(9,8)/4+F(2,7)*(hi(16,15)/2+hi(5,4))
five, six=1-linear-7*Q,1-linear-9*Q
assert five>F('.52483') and six>F('.42910')
print('five whole / six through CT:',float(five),float(six))
majority=five-16*(S-lo(50,49)/128)
assert majority>F('.50054') and 2*majority-1>F('.00108')
print('five and 19 through 0.1225 / simultaneous pair:',float(majority),float(2*majority-1))
for beta,gamma,a,claimed in [(F('.87'),F('.00003'),F('.0005'),F('.00141')),
                              (F('.8'),F('.002'),F('.05'),F('.03020')),
                              (F('.72'),F('.01'),F('.07'),F('.01317')),
                              (F(0),F('.00035'),F('.19'),F('.00474'))]:
    assert F('.24')+F(3,4)*(1+gamma)<1
    small=h0+bounds(min(F('.8'),beta)*F(3,2))[1]/16 if beta else 0
    if beta>F('.8'):
        small+=bounds(beta/F('.8'))[1]/8
    margin=six-14*small-2*gamma/F('.24')-2*bounds(1/(1-a))[1]
    assert margin>claimed
    print('exponent, lower, upper, fraction',str(beta/4),
          float((1+gamma)/4),float((2-a)/4),float(margin))
