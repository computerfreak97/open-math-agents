# At most one clean ternary root for every binary exponent through 2047

Suppose n is unitary perfect and its only repeated odd prime is 3. Put a=v₂(n) and e=v₃(n). A clean root is an ordinary prime r>3 dividing 3^e+1 whose complete path to a Mersenne prime consists of steps x+1=2y, with y an ordinary prime.

For every a≤2047, with no upper bound on e, the complete equivalence is

```text
r is clean  iff  e is odd and either (r=7 and 3 divides e) or (r=61 and 5 divides e).
```

The two possibilities cannot coexist because 15 cannot divide the odd ternary exponent in this family. Every other ordinary root has a departure from the clean path. The earlier a=1268 result additionally excludes the three-divisible option at that specific binary exponent. The proof uses the locally verified list of Mersenne prime indices through 2048 and requires no GIMPS premise. [Lean replay, exact statements and standard-axiom logs](1052-binary-2047-two-clean-roots.zip) · [earlier pure-root analysis](SixHalvingProgressions.md).

The pure terminal consumes A units of the binary budget, hence A≤a+1. In the three-free case the earlier exact list reduces to the 61 branch because both competing periods contain 5 and 7. When 3 divides e, use the global odd-index prime floor and the pair exclusions. A clean root forces e to be odd, and no prime q with 3<q<877 can then divide e. At the fourteen ordinary terminal exponents A≤2048, every root other than 7 forces such a q. The modular certificates test (−3)^((r−1)/q^v) modulo r with q^v the q-primary part of r−1. A nontrivial residue forces q to divide the signed order and thus e. FactorDB provided factorizations of 2^(A−1)−1; the proof verifies just the factors and residues used. [FactorDB at A=1279](https://factordb.com/api?query=2%5E1278-1).

## A new unrestricted odd period

For every binary exponent, 11213 cannot divide an odd e in this family. FactorDB lists the prime Q=2591811105128977 in 3^11213+1. At any odd multiple of 11213, the ternary seed forces Q. Its shifted value forces the ordinary prime 3058133677; that prime in turn forces 281. Both 3058133677+1 and 281+1 are divisible by 47, contradicting the simplicity of 47 in n. The Lean checker certified the prime certificates, seed residue, both successor edges and the collision. The remaining 5,334-digit seed cofactor was unused. [FactorDB seed record](https://factordb.com/api?query=3%5E11213%2B1).

The two-root result uses the prior unrestricted odd-index floor, including adammcarter’s merged period obstructions at 359, 487, 499 and 577 and the previous joint small-factor exclusions. The new arithmetic at A=11213 uses the established unique-supplier argument and credits FactorDB for the first factor. The public archive entry points are physical_two_root_iff, physical_unique_clean and exclude_index_11213 in Erdos1052.ConcreteForest.CrossSupply.
