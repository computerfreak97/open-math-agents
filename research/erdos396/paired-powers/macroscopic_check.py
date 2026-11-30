"""Check finite Bonferroni sandwiches exactly and the predicted saddle correction."""
from math import comb, exp, expm1, log, sqrt
import numpy as np
from scipy.optimize import brentq
from scipy.special import expi
from scipy.stats import nbinom


def partial(n, cutoff):
    return sum((-1)**j * comb(n, j) for j in range(min(n, cutoff)+1))


def bracket(n, cutoff):
    a, b = partial(n, cutoff), partial(n, cutoff - 1)
    return min(a, b), max(a, b)


def check_brackets():
    checks = 0
    for n in range(14):
        for m in range(14):
            exact = int(n == m == 0)
            for j in range(1, 10):
                for l in range(1, 10):
                    low0, high0 = bracket(n, j)
                    low1, high1 = bracket(m, l)
                    top = high0*high1
                    bottom = top - (high0-low0)*high1 - (high1-low1)*high0
                    assert bottom <= exact <= top
                    assert top-bottom == comb(n,j)*high1 + comb(m,l)*high0
                    checks += 1
    return checks


def H(s):
    return expi(s) - np.euler_gamma - np.log(s)


def check_saddle(b):
    z = b / 13
    s = brentq(lambda x: expm1(x)/x-z, 0.000001, 4*log(b))
    radius = round(14*sqrt(2*b))
    failures = np.arange(max(0,b-radius), b+radius+1)
    masses = nbinom.pmf(failures, b, 0.5)
    assert abs(masses.sum()-1) < 1e-10
    jumps = 2*b/(b+failures+1)
    observed = np.dot(masses, H(s*jumps)-H(s))
    predicted = ((s-1)*exp(s)+1)/(4*b)
    return s, observed, predicted


if __name__ == "__main__":
    print("exact two-type pointwise inversion bounds", check_brackets())
    print("b  saddle  measured log-cumulant excess  term  absolute error")
    errors = []
    for b in (512, 2048, 8192, 32768, 131072, 524288):
        s, measured, term = check_saddle(b)
        errors.append(abs(measured-term))
        print(f"{b:6d} {s:.6f} {measured:.8f} {term:.8f} {errors[-1]:.8f}")
    assert errors[-1] < .001
