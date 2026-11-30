"""Recompute polynomial digit budgets after the extra lifted-root test."""
from collections import Counter
from fractions import Fraction as F
from math import factorial
from pathlib import Path
from runpy import run_path

here=Path(__file__).resolve().parents[1]
octic=run_path(str(here/'nested-seven'/'check_seven.py'))
z=octic['z']
P=octic['P']
data=octic['types']()
lifted=[]
changes=Counter()
for row in data:
    newrow=[]
    for f,levels in row:
        enlarged=set(levels)
        if f.degree()==2:
            for h in range(2,9):
                if h in levels:continue
                c=octic['L'][h-1].rem(f)
                previous=octic['L'][h-2].rem(f)
                assert c.degree()==0
                if h*c.nth(0)!=previous.nth(1):
                    enlarged.add(h)
                    changes[h]+=1
        newrow.append((f,tuple(sorted(enlarged))))
    lifted.append(newrow)
octic['low'].__globals__['types']=lambda:lifted
print('octic added levels (counts of quadratic labels)',dict(sorted(changes.items())))
for v in (69,123):
    print('octic all nineteen through parameter height, class',v,
          1-octic['low'](v,F(1),False))
far=octic['far'](123,F(161,160))
for b in (F(93,100), F(19,20),F(97,100),F(99,100),F(1)):
    margin=1-octic['low'](123,b,True)-octic['D'](1)/18-far
    print('octic complete row 10, other 18 through',b/8,'fixed-class margin',f'{margin:.9f}')
assert changes=={2:12,4:10,6:10}
assert 1-octic['low'](69,F(1),False)>octic['D']('.94425')
assert 1-octic['low'](123,F(1),False)>octic['D']('.94339')
uniform=1-octic['low'](123,F(1),True)-octic['D']('.875585')-octic['D'](4*200)/(250*49)
assert uniform>octic['D']('.00250')
print('uniform row 10 and other eighteen through N^(1/8-tau)',f'{uniform:.9f}')
gamma=F(1,128)
theta=F(7,64)
level=(F(1,2)-theta*(1+gamma))/(1-2*theta)
newnear=4*gamma/level
spectral=1-octic['low'](123,F(1),True)-octic['far'](123,1+gamma)-octic['D'](newnear.numerator)/newnear.denominator
assert spectral>octic['D']('.0469')
print('with summed spectral transition at 1/128',f'{spectral:.9f}')

from math import isqrt
from sympy import factor_list, symbols, rem
from fractions import Fraction
from runpy import run_path
rational=run_path(str(here/'fixed-shift'/'check.py'))['log_bounds']
def upper(a,b):
    return rational(F(a,b))[1]
S=sum((upper(k+2,k+1)/2**k for k in range(7,150)),F(1,2**149))
H=S+upper(8,7)/64+upper(7,6)/32
Q=H+upper(6,5)/16+upper(5,4)/8
lin=10*S+F(5,2)*(upper(8,7)/32+upper(7,6)/16)+F(5,4)*upper(9,8)/4+F(3,4)*(upper(16,15)/2+upper(5,4))
for added in range(1,6):
    js=[(a*a-1)//8 for a in range(13,13+4*added,4)]
    margin=1-lin-(5+2*added)*Q
    for j in js:
        a=isqrt(8*j+1)
        assert 8*j+1==a*a and a%4==1
        for k in (221+20*a,221-20*a):
            assert k<0 or isqrt(k)**2!=k
    print('complete sites',sorted({0,3,6,10,15,*js}),float(margin))
assert 1-lin-15*Q>F('.002')
for b in [F('.8'),F('.817')]:
    perlabel=H+upper(6,5)/16+rational(b/F('.8'))[1]/8
    margin=1-lin-7*Q-17*perlabel
    print('triangular 6 plus 22 through',b/4,float(margin))
