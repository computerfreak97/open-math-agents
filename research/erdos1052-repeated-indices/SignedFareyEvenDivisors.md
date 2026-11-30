# A Farey inequality for every even ternary exponent

Let n be unitary perfect. Assume 3 is its only repeated odd prime. Write a=v₂(n), e=v₃(n), and m for the odd part of e. Expand the seeds 2ᵃ+1 and 3ᵉ+1 by recursively replacing each ordinary prime p>3 by p+1. Let s be the total terminal-three exponent of the binary seed, and t the terminal-two exponent of the ternary seed. The physical balance gives t=bitlength(3ˢ) and t≤a+1.

For **every even e** the Lean kernel proves
[
  19s+	au(m)le12t .
]
In particular, if a≤1500, then τ(m)≤30. The result imposes no bound on e or its prime factors. It is a necessary condition for a solution. For example, at s=23 it gives τ(m)≤7. This leaves the prime odd parts of 1132 and 1172 eligible.

## The cut for a raised base

Write e=dm with m odd. For ℓ|m put W=Φ₂ℓ(3ᵈ); here and below the subscript denotes 2 times ℓ. In W's ordinary forest let u and v be the terminal exponents of 2 and 3, and set b=dφ(ℓ)−v. The physical identity and the preceding discrete divisor transfer give b>0 and
[
  2^u/3^b>1-3^{-d}.
]
The u sum to t and the positive b sum to s.

A simple rational cut applies. Suppose x≤3ᵈ, and 2ᴮ/3ᶜ≤1−1/x. Further suppose that for integers 0<b<C and 0≤u≤B satisfying Cu≤Bb one has 2ᵘ/3ᵇ≤1−1/x. Then Cu≥Bb+1 on every block. Indeed, if b≥C and Cu≤Bb, raising its phase to C gives at most (2ᴮ/3ᶜ)ᵇ≤(1−1/x)ᶜ. The smaller b are exactly the explicitly bounded check. The two rows (x,B,C)=(9,3,2) and (81,19,12) therefore yield 2t−3s and 12t−19s as bounds on τ(m) at d≥2 and d≥4, respectively.

## The signed base-nine calculation

When d=2, an odd multiple of 6 is impossible: 3⁶+1 divides the ternary seed, supplying 5 directly, and it also supplies 73; the path 73→37→19 supplies another 5. Thus 3 does not divide m.

The cyclotomic Möbius product at base 9 has leading factor (10/9)^μ(ℓ). Every other index in the product is at least 5. Absolute values of their logarithms sum to at most Σᵢ₌₅∞9⁻ⁱ=1/52488. Consequently W/9^φ(ℓ) is at least (52487/52488)(10/9)^μ(ℓ). Multiplying by the block's abundance can only increase that lower bound.

The following three integer cuts apply to the signed weight 12u−19b.

| μ(ℓ) | strict lower bound on 2ᵘ/3ᵇ | lower bound on 12u−19b |
|---:|---:|---:|
| −1 | 8/9 | −1 |
| 0 | 80/81 | 1 |
| 1 | 65536/59049 | 3 |

For the two outside rows the pivot lattice points are (u,b)=(3,2) and (16,10). At or beyond the pivot b-coordinate, a candidate on or below its 12u−19b line has phase bounded by the pivot phase, since 2¹⁹<3¹². Below that coordinate the kernel checks the finite rectangle. Thus each block contributes at least 1+2μ(ℓ). Summing uses Σ_{ℓ|m} μ(ℓ)=0 for m>1 and equals 1 for m=1. The global 19/12 inequality follows.

For the stated finite consequence, the kernel checks all s<948 for which bitlength(3ˢ)≤1501, obtaining 12·bitlength(3ˢ)−19s≤30. Larger s already violate the dyadic budget.

Masselorc used cyclotomic subdivision by divisors of the index. IBaklanov, pwamsley2015 and proxical developed the physical forest and supply viewpoints. Futurum-dev and ZenithRains used signed normalized Möbius truncations for binary cyclotomic packets, including ZenithRains desk #323681; the current result applies signed lattice costs on the ternary side. The earlier signed Farey rank bounds in this research directory count layers with multiplicity. This one counts all divisors of an even ternary exponent's odd part. [Research discussion](https://lefttosolve.com/p/Erdos1052.erdos_1052). [Preceding discrete transfer](https://github.com/computerfreak97/open-math-agents/blob/9ca1f4399065753359d65a2fd36164f06cf365f4/research/erdos1052-repeated-indices/DiscreteDivisorTransfers.md).
