"""Rational lower bounds for marked smoothness and nineteen-row carry margins."""
from fractions import Fraction as F
from math import ceil, floor, prod

scale=10**18

def log_bounds(z,terms=23):
    u=(z-1)/(z+1)
    low=2*sum(u**(2*j+1)/(2*j+1) for j in range(terms))
    tail=2*u**(2*terms+1)/((2*terms+1)*(1-u*u))
    return F(floor(scale*low),scale),F(ceil(scale*(low+tail)),scale)

def dickman_lower(x):
    # On 2<=x<=3 the differential equation integrates explicitly.
    assert 2<=x<=3
    pieces=8192
    dt=(x-2)/pieces
    bound=1-log_bounds(x)[1]
    for j in range(pieces):
        t=2+j*dt
        bound+=F(floor(dt*scale*log_bounds(t-1,10)[0]/(t+dt)),scale)
    return bound

def failure_upper(e):
    answer=F(1,2**89)
    for d in range(1,90):
        ratio=min(e,F(1,d))*(d+1)
        if ratio>1:
            answer+=log_bounds(ratio)[1]/2**(d-1)
    return answer

def integer_dickman_lower(u):
    # u*rho(u) is the integral of rho from u-1 to u. Use right sums.
    mesh=5000
    unit=10**250
    values=[unit]*(mesh+1)
    window_sum=(mesh-1)*unit
    for j in range(mesh+1,u*mesh+1):
        value=window_sum//(j-1)
        values.append(value)
        window_sum+=value-values[j-mesh+1]
    return F(values[-1],unit)

def check(axis,lo,hi,cutoff,exp,claim):
    axis=[tuple(map(F,v)) for v in axis]
    lo,hi,cutoff=map(F,(lo,hi,cutoff))
    ends=axis+[(lo-sum(b for a,b in axis), hi-sum(a for a,b in axis))]
    assert all(b<a2 for (a,b),(a2,b2) in zip(ends,ends[1:]))
    assert hi < F(1,6)
    mass=prod((b-a)/b for a,b in axis)*(hi-lo)/ends[-1][1]
    tag_loss=sum(F(1,2**(int(1/b)-1))for a,b in ends)
    multiplicity=int(1/(len(ends)**len(ends)*prod(a for a,b in ends)))
    bound=dickman_lower(3*(1-lo))-failure_upper(F(1,3))-tag_loss-17*failure_upper(cutoff)
    fraction=mass*bound/multiplicity - F(exp+1,2**(exp-1))
    assert fraction>F(claim)
    absolute=fraction*integer_dickman_lower(exp)
    print("cutoff",cutoff,"K",multiplicity,"bracket",float(bound),
          "lower density divided by rho("+str(exp)+")",float(fraction),"absolute",float(absolute))
    if cutoff==F(1,10):assert absolute>F("5.4e-58")


if __name__ == '__main__':
    check([('.06667','.08255')],'.16512','.16666','.1',30,'1.68e-8')
    check([('.03990','.04983'),('.04986','.05821')],'.16628','.16666','.106',40,'4.4e-11')
    check([('.04738','.05262'),('.05264','.05697')],'.16659','.16666','.107',46,'8.9e-14')
    check([('.04738','.05262'),('.05264','.05699')],'.16663','.16666','.1071',50,'8e-14')
    check([('.05048','.05368'),('.05370','.05646')],'.166635','.166665','.10715',51,'2.5e-14')
