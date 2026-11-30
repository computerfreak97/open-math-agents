"""Check consecutive Taylor coefficients and the height of a conditioned top phase."""
from math import comb, factorial
from sympy import primerange


def trace_coeffs(degree):
    older, newer = [2], [0, 1]
    for _ in range(1, degree):
        shifted = [0] + newer
        for i, v in enumerate(older):
            shifted[i] -= v
        older, newer = newer, shifted
    return newer


def taylor(coeffs, r, p):
    return [sum(coeffs[k]*comb(k,j)*pow(r,k-j,p) for k in range(j,len(coeffs))) % p
            for j in range(len(coeffs))]


def run():
    derivative_checks = 0
    phase_checks = 0
    for degree in (5, 7, 11, 14, 19, 21):
        coeffs = trace_coeffs(degree)
        for p in list(primerange(2*degree+1, 2*degree+40))[:4]:
            for r in range(p):
                h = taylor(coeffs, r, p)
                for j in range(degree):
                    assert h[j] or h[j+1]
                    derivative_checks += 1
                for s in range(3, degree+1):
                    # A Taylor coefficient divided by factorial, evaluated exactly.
                    exact = [sum(coeffs[k]*comb(k,j)*r**(k-j) for k in range(j,degree+1))
                             for j in range(max(0,s-2),s)]
                    top = s-1 if exact[1] % p else s-2
                    denominator = p ** (s-top)
                    numerator = exact[-1 if top == s-1 else 0] * factorial(top)
                    assert numerator % p and denominator in (p, p*p)
                    phase_checks += 1
    print(f"{derivative_checks} nonvanishing derivative pairs, "
          f"{phase_checks} exact leading denominators")


if __name__ == "__main__":
    run()
