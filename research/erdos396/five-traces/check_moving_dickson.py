"""Local Dickson fibers at independently varying prime index and prime modulus."""
from math import gcd


def trace_lucas(t, m, modulus):
    # After each bit hold U_n,U_{n+1}; the companion recurrence has determinant 1.
    u, v = 0, 1
    for bit in bin(m)[2:]:
        trace = (2*v-t*u) % modulus
        u2 = u*trace % modulus
        v2 = (v*v-u*u) % modulus
        if bit == "0":
            u, v = u2, v2
        else:
            u, v = v2, (t*v2-u2) % modulus
    return (2*v-t*u) % modulus, u


def test():
    checks = 0
    double_lifts = 0
    for p in (23, 29, 31, 37, 41, 43, 47, 53):
        for ell in (5, 7, 11, 13, 23, 101, 1009):
            a = 5
            m = a * ell
            data = [trace_lucas(t, m, p) for t in range(p)]
            for h in range(-16, 17):
                roots = [t for t, (y, _) in enumerate(data) if (y-h) % p == 0]
                if ell == p:
                    assert len(roots) <= a
                    continue
                assert len(roots) <= 2*(gcd(m,p-1)+gcd(m,p+1))
                for t in roots:
                    y, u = data[t]
                    assert (y*y-4 - (t*t-4)*u*u) % p == 0
                    lifts = [v for v in range(t, p*p, p)
                             if (trace_lucas(v,m,p*p)[0]-h) % (p*p) == 0]
                    if (m*u) % p:
                        assert len(lifts) == 1
                    else:
                        assert h in (-2,2) and (t*t-4) % p != 0
                        assert len(lifts) == p
                        count = sum(trace_lucas(v,m,p*p)[1] == 0
                                    for v in range(t,p*p,p))
                        assert count == 1
                        double_lifts += 1
                checks += 1
    print(f"{checks} local row-fiber checks, {double_lifts} critical "
          "fibers with a unique lifted critical point")


if __name__ == "__main__":
    test()
