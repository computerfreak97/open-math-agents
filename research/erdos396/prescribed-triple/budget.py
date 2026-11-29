from decimal import Decimal as D
from fractions import Fraction as F
from pathlib import Path
from runpy import run_path

setup=run_path(str(Path(__file__).resolve().parents[1]/'prescribed-pair'/'budget.py'))
S,ln=setup['tail'],setup['ln']
theta=D('.5001')
single=2*S(F(1,2))+theta/2*ln(F(4,3))+theta*ln(F(3,2))
for lower,upper,with_complete,claim in [
    (F(1,3),F(4,5),True,D('.01')),
    (F(1,4),F(3,4),True,D('.01')),
    (F(3,10),F(18,25),False,D('.06')),
    (F(1,4),F(69,100),False,D('.03')),
]:
    if with_complete:
        loss=single+20*S(lower)+4*theta*ln(1/upper)
    else:
        loss=22*S(lower)+5*theta*ln(1/upper)
    margin=1-loss-D('1e-54')
    assert margin>claim,(lower,upper,margin)
    print('all rows through',lower/2,'three high above',upper/2,
          'one fully paid',with_complete,'margin',format(margin,'.9f'))


def two_complete(lower, upper):
    interior = D('.4999')
    high_hit = interior * ln(F(3,2))
    return (1 - 4*S(F(1,2)) - 3*theta/2*ln(F(4,3)) - 3*theta*ln(F(3,2))
            + 2*high_hit**2 - 18*S(lower)
            - 2*(theta-high_hit*interior)*ln(1/upper) - D('1e-53'))


for lower,upper,claim in [(F(1,4),F(24,25),D('.0038')),
                          (F(9,40),F(19,20),D('.0103')),
                          (F(1,5),F(14,15),D('.0053')),
                          (F(1,6),F(13,14),D('.0061')),
                          (F(7,25),F(1),D('.0045'))]:
    margin=two_complete(lower,upper)
    assert margin>claim
    print('two complete, all through',lower/2,'third above',upper/2,
          'localized logarithmic margin',format(margin,'.9f'))


def quadratic_moment(lower, upper, logarithmic):
    interior = D('.4999')
    q = interior * ln(F(3,2))
    correction = q*(3*S(F(1,2))+2*S(lower))
    margin = two_complete(lower,upper)+correction-D('1e-52')
    if not logarithmic:
        margin -= 2*q**2+2*q*interior*ln(1/upper)
    return margin


for lower,upper,logarithmic,claim in [
    (F(1,6),F(99,100),False,D('.0021')),
    (F(1,5),F(1),False,D('.0074')),
    (F(1,4),F(13,14),True,D('.0070')),
    (F(1,5),F(9,10),True,D('.0055')),
    (F(3,10),F(1),True,D('.0026')),
]:
    margin=quadratic_moment(lower,upper,logarithmic)
    assert margin>claim
    print('quadratic marked digits', 'localized' if logarithmic else 'ordinary',
          'all through',lower/2,'third above',upper/2,'margin',format(margin,'.9f'))
