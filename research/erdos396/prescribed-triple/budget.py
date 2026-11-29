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
