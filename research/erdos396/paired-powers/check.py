"""Rational bounds for the two-center and outer-prime losses."""
from fractions import Fraction as F
from math import comb
from pathlib import Path
from importlib.util import module_from_spec, spec_from_file_location
p=Path(__file__).resolve().parents[1]/"two-conditioned"/"check.py"
spec=spec_from_file_location("window_bounds",p)
prior=module_from_spec(spec)
spec.loader.exec_module(prior)
lo,hi=prior.dickman_table(42)

def failure(r,b):
    return F(sum(comb(r-1,j) for j in range(min(r,b))),2**(r-1))

def outer(b):
    # T_b(1/20) <= sum f_b(r)/r. At r>=120, f_b(r+1)/f_b(r)
    # <= r/(2*(r-b+1)) < 3/5 for every b<=9.
    assert b<=9
    return sum(failure(r,b)/r for r in range(20,120))+5*failure(120,b)/(2*120)

def center(u,b):
    # For t<=1/u, with r=floor(1/t), f_b(r)/t <= (r+1)f_b(r).
    # The ratio of upper bounds at successive r is <= (r+2)r/((r+1)2(r-b+1)).
    assert (u+2)*u < (u+1)*2*(u-b+1)
    return (u+1)*failure(u,b)

if __name__=='__main__':
    for b,u,minimum in [(1,20,'5.95e-58'),(2,20,'5.94e-58'),(3,20,'5.85e-58'),
                        (5,20,'3.43e-58'),(8,29,'3.52e-96'),(9,38,'6.89e-138')]:
        margin=1-17*outer(b)-2*center(u,b)
        bound=F(lo[u*prior.mesh],prior.unit)**2*margin
        assert bound>F(minimum)
        print(b,u,'margin',float(margin),'lower',float(bound))
    assert 17*outer(9)<F('.964')
