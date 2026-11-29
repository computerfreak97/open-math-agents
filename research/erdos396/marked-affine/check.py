"""Outward lower margins from the quadratic one-affine-factor marked law."""
from decimal import Decimal as D, getcontext
from fractions import Fraction as F
from functools import lru_cache
from pathlib import Path
from runpy import run_path

getcontext().prec = 65
root = Path(__file__).resolve().parent.parent
budget = run_path(str(root / "prescribed-pair" / "budget.py"))
ln = budget["ln"]
upper_shell = lru_cache(None)(budget["tail"])

def as_decimal(x):
    return D(x.numerator) / D(x.denominator)

def tag_bound(worst, remaining, labels, beta, grid=400):
    """Integrate only bins with a positive lower margin on every selected tag."""
    other = 7 * upper_shell(F(1, 2)) + as_decimal(remaining)*ln(F(2))
    other += labels * upper_shell(beta)
    terms=[]
    for i in range(grid // 2, grid):
        lo, hi = F(i, grid), F(i+1, grid)
        margin = 1 - other - upper_shell(1-lo)
        if margin > D('1e-52'):
            terms.append(margin * ln(hi / lo))
    return (1-as_decimal(worst))*sum(terms) - D('1e-48')

if __name__ == "__main__":
    for modulus, labels, worst, rest in [
        (264, 15, F(3,5), F(4,5)),
        (264, 16, F(3,5), F(4,5)),
        (840, 16, F(2,3), F(5,6)),
    ]:
        for b in [F(1,4),F(3,10),F(31,100),F(8,25),F(641,2000)]:
            v=tag_bound(worst,rest,labels,b)
            if v>0:print(modulus,labels,"endpoint exponent",b/2,"ordinary lower",format(v,'.12f'))
