"""Verify the joint deductions on the original K=28 smooth subpopulation."""
from contextlib import redirect_stdout
from fractions import Fraction as F
from io import StringIO
from pathlib import Path
from runpy import run_path

here = Path(__file__).resolve().parent
with redirect_stdout(StringIO()):
    lifted = run_path(str(here/'check_lifted_budget.py'))
    spectral = run_path(str(here.parent/'growing-five'/'check_spectral_average.py'))
c = F('.09930772')
Q = lifted['Q']
S = lifted['S']
small = spectral['small']
log_hi = lifted['hi']
# Other 7 quadratic factors and six affine factors: signed total 2/7.
for extras, low, high, claim in [
    (0,0,1,'.00357'), (0,'.085',1,'.00107'), (0,'.08','.9990','.00097'),
    (1,'.075',1,'.00117'), (2,'.06',1,'.00016'), (0,'.06','.9972','.00025')]:
    s = F(high)
    b = 4*F(low)
    lower_loss = (27-extras)*small(b) if b else 0
    # Negative affine roots have zero upper loss here even if tested separately.
    upper_loss = (F(7,8)+F(2,7))*log_hi(s.denominator,s.numerator)
    margin = c-2*Q-extras*S-lower_loss-upper_loss
    assert margin > F(claim), (margin,float(margin),claim)
    print('extra negative roots',extras,'all 19 low',str(b/4),'six high',str(s/4),'margin',float(margin))
