# The complete ternary path with at most one exceptional edge

Let e≥1. Suppose the odd part r of 3^e+1 is one prime greater than 3. At each prime x on its successor path, remove all powers of 2 and 3 from x+1. Require the remainder to be either 1 or one ordinary prime y>3. Except at at most one internal vertex, require x+1=2y. The exceptional internal edge may have any multiplier 2^b3^j, and its location is unrestricted. The terminal may have any shift 2^A3^j. The exterior binary forest in a unitary perfect number is unrestricted.

The complete list is

| e | Complete ordinary path | Terminal shift |
|---:|---|---|
|2|5|6|
|3|7|8|
|4|41 → 7|8|
|5|61 → 31|32|

In particular there is no example with e≥6. If every internal edge is a pure halving edge, the e=4 row disappears. PanPapag's #401387 handles the immediate mixed ternary recipient. The project also has global one- and two-exception results. Here the premise applies only inside the ordinary part of one ternary donor. The source fractions and the parity of e matter. [PanPapag's direct-root result](https://lefttosolve.com/api/desk/board?problem=Erdos1052.erdos_1052.R1.H2.R1.H1.R1.H1.R1.H3.R1.H1.R3.H1&since=401386), [Erdős 1052 board](https://lefttosolve.com/p/Erdos1052.erdos_1052).

## Odd e and an exceptional internal edge

For odd e>1, r=(3^e+1)/4 is 1 modulo 3. If the first i links are pure, their last vertex x still has residue 1 modulo 3 and

    H₀=2^{i+2},        H₀ x=3^e+H₀−3.

The following exceptional edge x+1=2^b y must have b≥2, and its 3-part is 1. In particular

    C=2H₀−3,        H₁=2^b H₀,        H₁ y=3^e+C.

The remaining k pure links end at z=2^A3^j−1. With 2^B=H₁2^k,

    2^{A+B}3^j = 3^e + L,        L=2^{B+1}−H₁+C,        0<L<2^{B+2}.

The parity of x gives i+1≤v₂(r−1)=v₂(e−1), by lifting the exponent at 3^{e−1}−1. Consequently H₀≤2(e−1) and C<4e. Two further relations are

    v₂(3^e+C)=log₂ H₁,          v₂(3^e−(H₁−C))≥B+1.

Here H₁−C>0 is odd. The second integer is nonzero because y>3.

Write V=max(800,log(e+1)). Chim's rational two-logarithm bound gives

    log₂ H₁ ≤ 200000 log 3 log(C) V ≤ 5·10^5 V²,
    B+1     ≤ 200000 log 3 log(H₁−C) V ≤ 10^11 V³.

For the second expression the rational units are 3 and H₁−C, with exponents e and 1. For the first they are 3 and −C. Both odd units give g=D=f=1. The same rounded constants and height bounds are derived in our earlier use of Theorem 2.1. A dependent odd unit has absolute value 3^t, with t≤log₃ H₁ or log₃ C respectively. For a sum, v₂(3^e+3^t)≤2. For a nonzero difference, the valuation is at most 2+log₂(e+t), well below the displayed second bound. [Chim, Theorem 2.1](https://doi.org/10.1016/j.jnt.2024.07.012), [explicit specialization](TernaryReturnDeficitsAndDyadicDepth.md).

If e≥10^24, then 10^11 V³<e/4. This follows at e=10^24 on the constant portion of V and by monotonic increase of e/log³(e+1) on the remaining portion. Hence L<2^{e/4+2}. In particular 3^j≤L<3^e, since 3^j divides 3^e+L and otherwise 3^e would divide L. With m=A+B and n=e−j we have 0<n≤e and m<2e since 2^m≤3^e+L<4^e. Therefore

    0 < m log 2−n log 3 = log(1+L/3^e) < 2^{e/4+2}/3^e.

Rhin's explicit bound is at least (2e)^{-14} in this range. This is impossible for e≥10^24. For instance 2^{e/4+2}≤2^{e/2} and (3/√2)^e≥2^e>(2e)^14 already for integer e≥128, by induction. Thus e<10^24. [Rhin's effective irrationality estimate](https://doi.org/10.1007/978-1-4757-4267-1_11), [explicit all-height formulation, Proposition 31](https://www.math.toronto.edu/siefkenj/homepage/papers/kc-minimality.pdf).

Now i≤80. Let W=2^160. The order of 3 modulo W is 2^158, as shown by its powers at 2^157 and 2^158. For each 0≤i≤80, compute the least nonnegative exponent of 3 giving −C modulo W. All 81 representatives exceed 10^24. This gives log₂ H₁<160. For 2≤b<160−i−2, compute the representative for H₁−C. Of the 9396 entries the only representatives below the cutoff are (i,b,e)=(0,3,3),(1,5,5). Each gives 3^e=H₁−C exactly, impossible when y>3. Therefore B<160. The integer verification checks the power back for every representative. Its lifting algorithm removes one binary digit of the exponent at a time. [Exact replay program](check-one-exception-spine.py), [all 9477 residue representatives](one-exception-spine-residues.json).

Consequently L<2^161. If e≥200, the same logarithm comparison contradicts 3^e>2^161(2e)^14. This inequality holds at 200 and its ratio increases thereafter. We have proved e<200 for the exceptional-edge case.

## Paths whose internal multipliers are all 2

Let k be their number and v=v₂(3^e+1). Writing H=2^{v+k} gives 2^{A}3^j H=3^e+2H−2^v+1. For odd e>1, the preceding LTE argument gives H≤2(e−1), so the correction is less than 4e. For e≥100 this contradicts Rhin once again because 3^e>4e(2e)^14. The finite calculation includes all smaller cases, including a directly terminal root.

## Even e

Here r=(3^e+1)/2 and r+1=6(3^{e−1}+1)/4. For even e≥2 the latter quotient is odd and coprime to 3. If it is 1, then e=2. Otherwise it is the required ordinary prime, and the first multiplier is exactly 6. Every remaining edge must be pure. We have thereby returned to the whole odd-exponent source at e−1. The odd case bounds e−1<200.

## Finite check

The two integer enumerations run through e≤200. The first removes 2 and 3 at every step, stopping after two internal multipliers differ from 2. The second selects the exceptional position and computes the flanking strings by their closed forms. They give the same four prime paths. Their intermediate integer candidates include 365 at e=6 and 35 at e=7. The Lean theorem finite_census separately verifies that every exact ordinary prime path of cost at most one, for e≤200, requires e∈{2,3,4,5}. It proves the depth bound from the ordinary prime steps and uses a kernel-evaluated filter. The logarithmic bound and 160-bit residue computation above are separate ingredients. [Finite Lean proof and axiom report](1052-single-exception-census.zip).

The complete 160-bit residue check now also has a Lean replay. The kernel verifies no_first_class, no_second_class and finite_census with standard axioms, including all 9477 rows and uniqueness of the exponent below the order. The infinite cutoff still uses the published bounds of Chim and Rhin. [Full residue and finite census proof archive](1052-single-exception-160-residues.zip).
