"""Lower bounds on ordinary parameter density for the marked-divisor argument."""
from functools import lru_cache
from math import comb, factorial
from pathlib import Path
from runpy import run_path

shells = run_path(str(Path(__file__).resolve().parents[1] / "prescribed-pair" / "budget.py"))
F, D, ln = (shells[name] for name in ("F", "D", "ln"))
S = lru_cache(None)(shells["tail"])
log = lru_cache(None)(ln)


def dec(r):
    return D(r.numerator) / D(r.denominator)


def pair_margin(total, worst, roots, cutoff, marks, low, high):
    marked_cost = marks * D(2) ** (1 - (2 * marks // high))
    return (1 - 8 * S(F(1, 2)) - dec(total) * (log(F(4, 3)) / 2 + log(F(3, 2)))
            + dec(worst) * log(1 / (1 - low)) - marked_cost - roots * S(cutoff) - D("1e-52"))


def single(total, worst, roots, B):
    # Every used prime is > Z^.2501 and < Z^.3333, so at most three divide m~Z.
    mass = D(0)
    for k in range(2501, 3333):
        low, high = F(k, 10000), F(k+1, 10000)
        margin = pair_margin(total, worst, roots, B, 1, low, high)
        mass += max(D(0), margin) * log(high/low)
    return mass/3 - D("1e-48")


def several(total, worst, roots, B, marks, low, high):
    margin = pair_margin(total, worst, roots, B, marks, low, high)
    # Strict upper/lower trims at the exponents avoid the integer boundary.
    max_factors = marks // low
    boxes = log(high/low)**marks / factorial(marks)
    return max(D(0), margin)*boxes / comb(max_factors, marks) - D("1e-48")


if __name__ == "__main__":
    for M, total, worst, roots in [(264,F(7,5),F(3,5),15),(264,F(7,5),F(3,5),16),
                                   (840,F(3,2),F(2,3),16)]:
        args = total, worst, roots
        for B in (F(1,5), F(1,4), F(27,100)):
            value = single(*args, B)
            if B==F(1,5):
                assert value > (D(".00230") if M==264 else D(".000367"))
            if B==F(1,4):
                assert value > (D(".000686") if M==264 else D(".0000139"))
            print(M, roots, "one mark", "all-row exponent", B/2, "ordinary lower", f"{value:.11f}")
        B = F(29,100) if M==264 else F(27,100)
        value = several(*args, B, 2, F(8,25), F(33,100))
        assert value > (D("0.00000034") if M==264 else D("0.0000001"))
        print(M, roots, "two marks", B/2, f"{value:.11f}")
        if roots==15:
            value=several(*args,F(3,10),3,F(8,25),F(33,100))
            assert value>D("5e-12")
            print(M, roots, "three marks", F(3,20), f"{value:.16f}")
