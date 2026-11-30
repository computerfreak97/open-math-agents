"""Replay signed fixed-modulus classes and exact prime-band costs on Curio's quartic."""
from fractions import Fraction as F
from functools import cache
from math import gcd
from pathlib import Path
from runpy import run_path

quartic = run_path(str(Path(__file__).with_name("check_quartic_boxes.py")))
weights = quartic["shell_weights"]
upper_log = quartic["log_bounds"]
# Denominator, center, horizontal displacement, linear roots, nonlinear labels in four rows.
families = {
    "Curio": (3456, 109, 6, (-13,-11,-7,-5,5,7,11,13), 4),
    "Andrews": (384, 77, 2, (-9,-7,7,9), 6),
}

@cache
def signed(v, family="Curio"):
    D,C,shift,roots,_ = families[family]
    units = tuple(u for u in range(D) if gcd(u,D)==1)
    counts = [0] * 8
    for a in roots:
        coefficients = (4*a*(a*a-C), 6*a*a-2*C, 4*a)
        for u in units:
            acc = 0
            passed = 0
            for h, coefficient in enumerate(coefficients, 1):
                acc += coefficient * (v-a)**h
                residue = -acc * pow(u, h+1, D) % D
                if (2*residue > D or 2*residue == D and coefficient > 0
                        or residue == 0 and coefficient < 0):
                    passed |= 1 << (h-1)
            for mask in range(8):
                counts[mask] += int(not (mask & passed))
    high = []
    for s in (1, -1):
        g = (v+shift*s)**2-73
        bad = 0
        for u in units:
            residue = (g*u)**2 % D
            passed = (2*residue > D or 2*residue == D and s < 0
                      or residue == 0 and s > 0)
            bad += int(not passed)
        high.append(F(bad,len(units)))
    assert (v*v-C)%(2*shift)==0 and ((v*v-C)//(2*shift))%24 in (11,23)
    return tuple(F(c,len(units)) for c in counts),tuple(high)

def base(v, family="Curio"):
    q, w = weights(F(),F(1))
    counts, high = signed(v,family)
    return 1-families[family][-1]*q-sum(x*y for x,y in zip(w,counts))

if __name__ == "__main__":
    for v in (23,3415):
        counts, high = signed(v)
        print("z class",v,"prefix miss weights",[str(counts[i]) for i in (0,1,3,7)],
              "two high miss fractions",[str(i) for i in high],"baseline",float(base(v)))
    assert signed(23)[1] == (0,0) and signed(3415)[1] == (0,1)
    assert base(23)>F(".112200") and base(3415)>F(".477818")
    for v,upper,claim in ((19,(0,0),".222658"),(365,(1,0),".549854")):
        counts,high = signed(v,"Andrews")
        assert high == upper and base(v,"Andrews")>F(claim)
        print("Andrews class",v,"prefix weights",[str(counts[i]) for i in (0,1,3,7)],
              "upper",high,"baseline",float(base(v,"Andrews")))
    for lower, upper, claim in ((".25",".362",".0028"),(".251",".365",".0237")):
        lo,hi = map(F,(lower, upper))
        theta = F(7,64)
        k = (F(1,2)-4*theta*lo)/(1-2*theta)
        charge = 4*(4*lo-1)/k + 2*upper_log(F(1,2)/(4*hi-1))[1]
        remain = base(19,"Andrews")-charge
        assert remain>F(claim),(float(remain),claim)
        print("Andrews class 19 lower",lo,"upper",hi,"margin",float(remain))
    # Exponents below are always in N. Constants and endpoint strips are absorbed by strict margins.
    for v,lo,hi,all19,claim in (
            (23,".25",".36825","0",".00117"), (23,".2505",".370",".09",".01170"),
            (23,".25",".375",".15",".01174"),
            (3415,".25",".5",".20",".09829"), (3415,".25",".45",".115",".0080"),
            (3415,".25",".47",".165",".050")):
        lo,hi,all19 = map(F,(lo,hi,all19))
        loss = F()
        if lo>F(1,4):
            theta = F(7,64)
            k = (F(1,2)-theta*4*lo)/(1-2*theta)
            loss += 4*(4*lo-1)/k
        if v==23 and hi<F(3,8):
            loss += 2*upper_log(F(1,2)/(4*hi-1))[1]
        if v==3415 and hi<F(1,2):
            loss += 2*upper_log(1/(4*hi-1))[1]
        if all19:
            loss += 19*weights(F(),4*all19)[0]
        result = base(v)-loss
        assert result>F(claim),(v,lo,hi,all19,float(result),claim)
        print("class",v,"low",lo,"high",hi,"all nineteen",all19,"margin",float(result))
