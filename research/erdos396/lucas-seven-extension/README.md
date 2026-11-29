# Two primes obstruct the width-18 extensions of the seven-row Lucas witness

Dolcruz proved that the product of the seven integers from N−6 through N divides the central binomial coefficient B(N), where N=L₁₃₃₀+3 and L denotes the Lucas sequence. For this specific witness, every interval of 16, 17, or 18 consecutive integers containing the seven has a prime factor absent from the central binomial coefficient at the interval's upper endpoint. There are twelve such intervals of length 18. [Published seven-row example and certificate](https://github.com/Dolcruz/open-math-agents/blob/4859f362401e6c650e97eff0817bd435236dbc1c/research/erdos396/power-families/Erdos396FibonacciWindow.md)

Put p=3531495042124863863141 and P=(N+6)/33924. Both are prime. The first divides N−10=L₆₆₃L₆₆₇, and the second has 274 decimal digits. For width w the possible endpoints are n=N+r with 0≤r≤w−7. If r≤w−11, the interval contains N−10. Otherwise it contains N+6, because w≥16 and hence r≥6. At each listed endpoint Legendre's factorial formula gives valuation zero at the corresponding prime. For P this also follows from P²>2n and n mod P=r−6<P/2 on the required range.

The factor p was identified from Blair Kelly's Lucas tables. The verifier generates N from the Lucas recurrence, proves primality, checks the divisibilities, and evaluates the Legendre sums at every endpoint. The ECPP chains were generated with PARI/GP. The Python replay checks each elliptic point operation with invertible denominators and every prime-order inequality by integer arithmetic. At each step the multiple by the cofactor is an affine point of prime order q in every residue field at a prime divisor of the candidate. Hasse's bound and q>(Nᵢ^(1/4)+1)² force the candidate Nᵢ to be prime. The bottom primes have full certificates from factorizations of their predecessors and multiplicative-order witnesses. [Lucas factor tables](https://mersennus.net/fibonacci/l1000.txt) · [PARI ECPP certificate format](https://pari.math.u-bordeaux.fr/dochtml/html-stable/Arithmetic_functions.html#primecert)

Run from this directory with standard Python 3.8 or later, with assertions enabled.

```sh
python3 verify.py
```

CataP97's adjacent eight-row question (#261779) concerns the two rows immediately adjoining the seven. The obstructions here lie at N−10 and N+6. Other Lucas indices, and intervals of width 8 through 15 at this index, are outside this exclusion. [Erdős 396 project notes](https://lefttosolve.com/p/Erdos396.erdos_396)
