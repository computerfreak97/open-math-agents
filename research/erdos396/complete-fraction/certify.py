"""Outward bounds for three complete positions in an arbitrary width-19 set."""

from bisect import bisect_left
from fractions import Fraction as F
from math import factorial
from pathlib import Path
from runpy import run_path

root = Path(__file__).resolve().parents[1]
previous = run_path(str(root / "affine-colored" / "check_shared_tags.py"))
one_row = run_path(str(root / "complete-fraction" / "one_row.py"))
SCALE = 2**60
GRID = 350
CUTOFFS = tuple(sorted(map(F, (".09", ".10", ".11", ".12", ".13", ".14", ".15", ".155",
                        ".16", ".1625", ".165", ".1675", ".17", ".171", ".172",
                        ".1715", ".1716", ".1717", ".17175", ".1718", ".173", ".174", ".175", ".18"))))


def rank_discounts(cuts):
    """Lower sums for additional successful tests at ordered ranks two and three."""
    low, high = previous["dickman_grid"](30)
    rho_mesh, rho_scale = previous["MESH"], previous["SCALE"]
    u_one = sum(F(high[j*rho_mesh], rho_scale * 2**(j-1)) for j in range(2,31)) + F(1,2**29)
    rho_low = [value*SCALE//rho_scale for value in low]
    budgets = sorted((1-2*cut)*GRID for cut in cuts)
    increments = [0] * (len(budgets)+1)
    def add(start, stop, amount):
        lower, upper = bisect_left(budgets,start), bisect_left(budgets,stop)
        increments[lower] += amount
        increments[upper] -= amount
    # On cell (i/G,(i+1)/G), lo and hi enclose the discontinuous failure function.
    lower_f = {}
    upper_f = {}
    for cell in range(GRID//25,GRID//2):
        lower_band = -(-GRID//cell)-1
        upper_band = GRID//(cell+1)
        lower_f[cell] = SCALE >> (lower_band-1)
        upper_f[cell] = SCALE >> (upper_band-1)
    def density(a,b,c=None):
        last = b if c is None else c
        total = a+b if c is None else a+b+c
        if total + (2 if c is None else 3) > GRID:
            return 0
        idx = -(-(GRID-total)*rho_mesh // last)
        if idx >= len(rho_low):
            return 0
        denom = (a+1)*(b+1)
        if c is not None:
            denom *= c+1
        return rho_low[idx] // denom
    for first in upper_f:
        for second in range(GRID//25,first):
            d2 = density(first,second)
            gain = d2*(SCALE-upper_f[first])*lower_f[second]//SCALE**2
            add(first+second+2, 2*GRID, gain)
            for third in range(GRID//25,second):
                d3 = density(first,second,third)
                gain = d3*(SCALE-upper_f[first])*lower_f[third]//SCALE**2
                # When rank 2 certainly fails to fit, only rank 1 preceded rank 3.
                add(first+third+2,max(first+third+2, first+second), gain)
                # When all three certainly fit, the previous two tests must pass.
                add(first+second+third+3,2*GRID,gain*(SCALE-upper_f[second])//SCALE)
    running = 0
    result = {}
    for budget, increase in zip(budgets, increments):
        running += increase
        cut = (1-budget/GRID)/2
        result[cut] = u_one - F(running,SCALE)
    return result


def verify():
    low_c, high_c = one_row["density_bounds"](100000,29)
    assert F(".11422365") < low_c < high_c < F(".11427198")
    bounds = rank_discounts(CUTOFFS)
    total = F()
    old_hazard_lower = F()
    print("certified one-row range", float(low_c), float(high_c))
    reported = {F(cut): F(value) for cut,value in (
        (".10",".00985"), (".12",".00922"), (".14",".00757"), (".15",".00584"),
        (".16",".00373"), (".1625",".00319"), (".165",".00265"), (".1675",".00191"),
        (".17",".000797"), (".171",".000344"), (".1715",".000115"),
        (".1717",".000024"), (".17175",".00000115"),
    )}
    for cut in CUTOFFS:
        upper_t = previous["first_upper"](cut)
        lower_t = previous["first_lower"](cut)
        total += bounds[cut]*(upper_t-old_hazard_lower)
        # Fourth Bonferroni upper for no failure. The derivative is negative here.
        q = 19*lower_t
        upper_pass = sum((-q)**j/factorial(j) for j in range(5))
        assert 4*cut < 1 and 19*upper_t < 1
        margin = 19*(low_c-18*total) - 2*upper_pass
        print(float(cut), float(bounds[cut]), float(margin/17), flush=True)
        if cut in reported:
            assert margin/17 > reported[cut]
        old_hazard_lower=lower_t


if __name__ == "__main__":
    verify()
