"""Guard length optimization and finite source-neighborhood verification."""

from fractions import Fraction as F
from math import factorial
from pathlib import Path
from runpy import run_path

base = Path(__file__).resolve().parent
rank = run_path(str(base / "certify.py"))
hazard_upper = rank["previous"]["first_upper"]
hazard_lower = rank["previous"]["first_lower"]


def guarded_margin(sites, extra, hazard, cost, c_one):
    """edge is the largest of three; extra centers range up to the given shift."""
    last_index = sites - 3
    choices = []
    for guard in range(last_index + 1):
        width = 19 + extra + guard
        q = width * hazard
        upper_pass = sum((-q)**j/factorial(j) for j in range(5))
        assert q < 1
        incomplete = last_index - guard
        leakage = incomplete*(incomplete+1)//2
        numerator = sites*c_one - (sites*(width-1)+leakage)*cost - 2*upper_pass
        choices.append((numerator / (last_index+1), guard))
    return max(choices)


def check_guard_combinatorics():
    checked = 0
    # Compression to seven sites permits exhaustive testing of the guard inequality.
    width = 7
    for extra in (0,1,2):
        sites = width-extra
        last_index = sites-3
        for mask in range(2**sites):
            active = [i for i in range(sites) if mask >> i & 1]
            for first_defect in range(width+last_index+1):
                if first_defect in active:
                    continue
                for guard in range(last_index+1):
                    common = first_defect >= width+guard
                    true_anchors = sum(first_defect >= width+i for i in active[:-2])
                    leak = sum(i>guard and width+guard<=first_defect<width+i
                               for i in active if i<=last_index)
                    assert int(common)*(len(active)-2) <= true_anchors+leak
                    checked += 1
    print(checked, "finite guard examples")


def check_source():
    checks = 0
    for p in (2,3,5,7,11,17,19,23,41):
        for e in (1,2,3,5,7):
            prefix = p
            while prefix <= p**e+36:
                prefix *= p
            modulus = prefix*p**(2*e)
            initial = 16+p**e + prefix*(p**(2*e)-1)
            for index in range(17):
                for translate in (-1,0,1):
                    endpoint = initial-index+translate+2*modulus
                    anchor = initial-16+2*modulus
                    assert anchor%p**e==0 and anchor%p**(e+1)!=0
                    # At translate -1 a single low subtraction may borrow for p=2,e=1
                    # only if p**e+16-index == 0, excluded by the construction.
                    assert endpoint//prefix%p**(2*e)==p**(2*e)-1
                    checks += 1
    print(checks, "old-prime carry prefixes across translated centers")


def main():
    check_guard_combinatorics()
    check_source()
    cuts = tuple(sorted(set(rank["CUTOFFS"])|set(map(F,(".145",".15",".152",".153",
                                                        ".154",".1544",".1545",".1546")))))
    upper = rank["rank_discounts"](cuts)
    claims = {
        (0,F(".10")): F(".00968"), (0,F(".14")): F(".00520"),
        (0,F(".15")): F(".00182"), (0,F(".1545")): F(".0000385"),
        (1,F(".12")): F(".00218"), (1,F(".13")): F(".000990"),
    }
    cost = F()
    previous_hazard = F()
    for cut in cuts:
        if cut > F(".155"):
            break
        cost += upper[cut]*(hazard_upper(cut)-previous_hazard)
        previous_hazard = hazard_lower(cut)
        result = [guarded_margin(19-h,h,previous_hazard,cost,F(".11422365")) for h in (0,1)]
        for h, (margin, _) in enumerate(result):
            if (h,cut) in claims:
                assert margin > claims[h,cut]
        print(float(cut), *(f"{float(value):.10g} at guard {guard}" for value,guard in result))


if __name__ == "__main__":
    main()
