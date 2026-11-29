"""Enclose the two-center eighth-trace margins with rational arithmetic."""
from fractions import Fraction
from math import floor
from check import failure, prior, lo, hi


def local_mass(start, power):
    """Upper bound the off-center loss and the weighted center loss."""
    mesh, unit = prior.mesh, prior.unit
    stop = 140
    # The ratio f(r+1)/f(r) is at most r/(2(r-power+1)).
    assert power <= 9 and Fraction(stop, 2*(stop-power+1)) < Fraction(3, 5)
    tail = Fraction(5, 2*stop)*failure(stop, power)
    outer = tail
    center = tail*Fraction(hi[floor(start*(1-Fraction(1,stop))*mesh)], unit)
    for r in range(start, stop):
        weight = failure(r, power)*prior.log_bounds(1+Fraction(1,r))[1]
        outer += weight
        center += weight*Fraction(hi[floor(start*(1-Fraction(1,r))*mesh)], unit)
    return outer, center


if __name__ == '__main__':
    loglo,loghi = prior.log_bounds(Fraction(2))
    hmax = (1-loglo)/2 + Fraction(1,10000)*loghi
    assert 2*hmax < Fraction(31,100) and 1-6*hmax > Fraction(78,1000)
    assert 1-5*hmax > Fraction(229,1000)
    assert 1-5*(1-loghi)/2+Fraction(4,100)-Fraction(31,100)<0
    assert Fraction(31,100)+4*(Fraction(1,10000)-Fraction(78,1000)) < 0
    for b,u,claim in [(1,16,'1.22e-42'),(2,16,'1.21e-42'),(3,16,'1.14e-42'),
                      (4,16,'8.43e-43'),(5,17,'4.78e-47'),(6,21,'1.18e-62'),
                      (7,32,'8.50e-111')]:
        density = Fraction(lo[u*prior.mesh],prior.unit)
        off,_ = local_mass(16,b)
        _,center = local_mass(u,b)
        answer = density*(density*(1-17*off)-2*center)
        assert answer > Fraction(claim)
        print(b,u,float(answer),flush=True)
    assert 17*local_mass(16,7)[0] < Fraction(986,1000)
