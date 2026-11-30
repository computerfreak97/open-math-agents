"""Directed carry losses, residue-class moment budgets and seed congruences."""
from fractions import Fraction as F
from math import comb, factorial
from pathlib import Path
from runpy import run_path
import json

root = Path(__file__).resolve().parents[1]
cert = json.loads((root / "prime-power-marks" / "certificate-five.json").read_text())
logs = run_path(str(root / "fixed-shift" / "check.py"))["log_bounds"]
basis = run_path(str(root / "affine-colored" / "check_shared_tags.py"))
one_row = run_path(str(root / "complete-fraction" / "one_row.py"))
lo_t, hi_t = basis["first_lower"], basis["first_upper"]

def shortened(length):
    cuts = [F(c)/length for c in cert["bands"]]
    raw = [(19*lo_t(c),19*hi_t(c)) for c in cuts]
    rates = [(a[0]-b[1],a[1]-b[0]) for a,b in zip(raw[1:],raw)]
    result = -raw[0][1] - F(cert["maxViolation"],cert["scale"])
    for degrees,coef in cert["co"]:
        term = F(coef,cert["scale"])
        for d,(lo,hi) in zip(degrees,rates):
            term *= (lo if coef>0 else hi)**d/factorial(d)
        result += term
    return result

def check_intervals():
    original = shortened(F(1))
    assert F(".00073209") < original < F(".00073211")
    for l in ("1",".99999",".99998",".99995",".9999",".9998",".9997",".9995",".999",".998"):
        result = shortened(F(l))
        print(l, "truncated finite minorant", float(result), flush=True)


def paired_discounts(cuts, mesh=1200):
    # Both coordinates lie above u and below 1/2. Equal cells are dropped.
    u = F(23,100)
    scale = 2**64
    exact = [0]*(mesh+2)
    lowest = int(u*mesh)
    for i in range(lowest,mesh//2):
        fx = F(1,2**(mesh//i-1))
        for j in range(i+1,mesh//2):
            if 2*(i+j)<mesh:
                continue
            fy = F(1,2**(mesh//j-1))
            upper_count = 2+int(F(mesh-i-j,mesh)/u)
            weight = (fx+fy-fx*fy)/((i+1)*(j+1)*comb(upper_count,2))
            exact[i+j+2] += int(weight*scale)
    from itertools import accumulate
    gains = list(accumulate(exact))
    return {e: F(gains[int(mesh*(1-e))],scale) for e in cuts}

def complete_sites():
    c1, _ = one_row["density_bounds"](100000,29)
    cuts = sorted(set([F(k,1000) for k in range(60,191)] +
                      [F("0.125"),F("0.1275"),F("0.1285")]))
    discounts = paired_discounts(cuts)
    previous_lower = F()
    weighted = F()
    for e in cuts:
        upper_t,lower_t = hi_t(e),lo_t(e)
        upper_conditional = 1-logs(2*(1-e))[0]-discounts[e]
        weighted += upper_conditional*(upper_t-previous_lower)
        previous_lower = lower_t
        single = c1-18*weighted
        q=19*lower_t
        upper_pass=sum((-q)**k/factorial(k) for k in range(5))
        three=(19*single-2*upper_pass)/17
        if e in set(map(F,(".10",".12",".125",".1275",".1285",".13",".16",
                            ".175",".18",".182",".183",".184",".185",".186"))):
            print(float(e), "single and three", float(single),float(three),flush=True)
        claims={F(".10"):(".11228",".00860"),F(".125"):(".10398",".00225"),
                F(".1285"):(".10115",".0000307"),F(".16"):(".06451",None),
                F(".18"):(".01743",None),F(".185"):(".00362",None),F(".186"):(".00088",None)}
        if e in claims:
            low_one,low_three=claims[e]
            assert single>F(low_one)
            if low_three is not None:
                assert three>F(low_three)

def seed_checks():
    from math import isqrt
    def vp(n,p):
        v=0
        while n%p==0:
            n//=p
            v+=1
        return v
    def carries(n,p):
        total=0
        d=p
        while d<=2*n:
            total+=2*(n%d)>=d
            d*=p
        return total
    primes=[p for p in range(2,150) if all(p%q for q in range(2,isqrt(p)+1))]
    count=0
    for seed in range(19,130):
        for p in primes:
            old=[vp(seed-j,p) for j in range(19)]
            E=sum(old)
            if E==0:
                continue
            for b in (1,2,5):
                low=p**(E+1)
                high=p**((b+1)*E)
                residue=seed%low + low*(high-1)
                for m in (residue,residue+7*high*low):
                    assert old==[vp(m-j,p) for j in range(19)]
                    assert carries(m,p) >= (b+1)*E
                    count+=1
    # e^(-.09)<.915, certified via exp(.09)>1+.09+.09²/2.
    a=F(915,1000)
    assert a*(1+F(9,100)+F(9,100)**2/2)>1
    source_loss=F(3,1000)*a**333*(F(334)/(1-a)+a/(1-a)**2)
    assert source_loss < F(1,10**10)
    assert F(".9995")-F(".003")>F(cert["maxBudget"])
    for length,threshold in (("1",".00073209"),(".9999",".00062650"),(".9995",".00020404")):
        assert shortened(F(length))-source_loss > F(threshold)
    print(count,"seed prime-profile and joint carry checks; source loss <",float(source_loss))

if __name__ == "__main__":
    check_intervals()
    seed_checks()
    complete_sites()
