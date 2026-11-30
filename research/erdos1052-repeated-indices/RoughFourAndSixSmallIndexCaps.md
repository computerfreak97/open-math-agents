# The remaining four-factor shapes at 1268 and six small-index multiplicity bounds

Suppose n is unitary perfect, 3 is its only repeated odd prime, and its ternary exponent e is odd. Put a=v₂(n). Write Ω and ω for prime factors counted with and without multiplicity.

At a=1268, if Ω(e)≥5 then e=p⁵, p⁶ or p⁷ for a prime p≥877. At Ω(e)=4 the complete remaining list consists of **p⁴**, **p³r** for distinct primes p,r≥877, or **5p³** for p≥877. In the p³r case the physical ternary contribution of the binary seed is exactly s=750; each of 11,31,127 belongs to the ternary forest. For 5p³ the earlier result gives s∈{750,762}, and the ternary forest contains 11,31,61. The four-leaf theorem at s=750 restricts the binary forest further in either case. The pure fourth power remains possible in this screen.

There are six additional implications throughout a≤1500.

| q dividing e | 3 | 5 | 7 | 11 | 13 | 19 |
|---|---:|---:|---:|---:|---:|---:|
| upper bound on Ω(e) | 8 | 7 | 6 | 6 | 5 | 4 |

## Why the computations suffice

Use the earlier two-implementation result that Ω(e)≥5 forces ω(e)≤2, that at most one small factor q<877 occurs and its multiplicity is one, and that q must belong to the displayed set. At 1268 the only permissible small factor is 5, and its presence gives Ω(e)≤4. For rough e at 1268 the previous divisor cap is τ(e)≤10. A rough mixed shape of rank at least five thus contains p⁴r: two distinct primes of total multiplicity six already give at least twelve divisors, and the other rank-five shape p³r² also gives twelve. A rough shape of rank four must be p⁴, p³r or p²r². The allocation computed here excludes p⁴r and p²r² and filters p³r to the claimed supply and vertices. The pre-existing overall bound at 1268 is Ω(e)≤7. [Prior two-implementation index and multiplicity bounds](https://github.com/computerfreak97/open-math-agents/tree/a1d33d41e0efa16b3c8fe6fe26227930ebf63753/research/erdos1052-repeated-indices). [Case with a factor 5](https://github.com/computerfreak97/open-math-agents/blob/66381fb2cf05069c0badd4fa36204acd6d0572b8/research/erdos1052-repeated-indices/FourFactorsIncludingFiveAt1268.md).

For each q in the table let k denote the claimed cap. If Ω(e)>k, the two-prime result and simplicity of q give q·p^k dividing e with p≥877. Consider only the divisor blocks indexed by divisors of q·p^k. Charge the exact blocks at 1 and q separately. The remaining 2k blocks occupy disjoint sets of ordinary vertices; their dyadic subtotals, unmarked-chain excess and total abundance are bounded even when other factors remain. The table records zero admissible partial allocations prior to any requirement of filling the full supply. Thus the exclusion applies to all multiples of q·p^k in the stated family. For 19 this uses k=4, applicable under the independently established rank-five reduction.

Both programs work with integer outward bounds on logarithms. The first propagates affordable masks in a chosen block order, bounding prefix abundance and the continuation of marked ordinary chains. The second uses an independent rational interval generator, changes the block ordering, and enforces the exact integer floor of each phase at every admissible subtotal. They can leave different supersets. For the exact p³r case their final masks number 20 and 19, respectively. All have s=750 and all contain 11,31,127. Their computations independently return zero for each of the eight exclusions (six small primes and the two rough mixed shapes).

The archive includes hashes of all generated numerical inputs, full outputs, both C++ implementations and their Python generators; running replay.sh regenerates inputs and compares outputs. This is an exact computational deduction, with the finite state coverage explained in the predecessor files and here. It has not been integrated into a single Lean theorem.
