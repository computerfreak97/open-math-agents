"""Exact moment-polynomial certificates for the least-repair bounds."""
from fractions import Fraction as F
from math import comb
from sympy import Matrix


def moments(labels, degree):
    """Cumulants labels/j and their ordinary moments."""
    values = [F(1)]
    for n in range(1, degree + 1):
        values.append(sum(comb(n-1, j-1) * F(labels, j) * values[n-j]
                          for j in range(1, n+1)))
    return values


def lower_tail(labels, degree, threshold):
    values = moments(labels, 2*degree)
    gram = Matrix(degree+1, degree+1, lambda i, j: values[i+j])
    powers = Matrix([threshold**j for j in range(degree+1)])
    coefficients = gram.inv() * powers
    coefficients /= (powers.T * coefficients)[0]
    shifted = [(-1)**j * sum(coefficients[t] * comb(t, j) * threshold**(t-j)
                             for t in range(j, degree+1))
               for j in range(degree+1)]
    assert shifted[0] == 1 and min(shifted) >= 0
    cost = F((coefficients.T * gram * coefficients)[0])
    return cost


def certify(name, labels, m, s, b, polynomial_degree,
            delta, margin, guaranteed, selected_repair, full_repair, transition=F(0)):
    assert 2*m*b <= 1 and F(1, 3) < F(49, 100)
    # Martin's sieve uses z=L^.49; its parameter s belongs to [1,3].
    assert delta < F(49, 100) and 1 <= (1-delta)/F(49, 100) <= 3
    tail = lower_tail(labels, m, s)
    sieve = 2*delta/(1-delta)
    remaining = margin - sieve - tail - transition
    assert remaining > guaranteed
    assert 1-delta/polynomial_degree < selected_repair
    assert 16-s*b/polynomial_degree < full_repair
    print(name, "moment cost", float(tail), "sieve", float(sieve),
          "lower proportion", float(remaining))


certify("quadratic atlas", 16, 3, F(61, 10), F(1, 6), 2,
        F(1, 2000), F('.004304'), F('.00054'), F('.99976'), F('15.492'))
certify("eleven cubic translates", 16, 2, F(8), F(1, 4), 3,
        F('.04'), F('.1113'), F('.00184'), F('.98667'), F('15.334'))
gamma, kappa = F('.00008'), F('.49')
assert 13*gamma + 2*kappa < 1 and gamma + kappa < 1
assert F('.500039') < (1+gamma)/2
certify("Land four consecutive", 17, 4, F(5), F(1, 8), 2,
        F('.00015'), F('.00094'), F('.00007'), F('.999926'), F('15.688'),
        transition=2*gamma/kappa)
