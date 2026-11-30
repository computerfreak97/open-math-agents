# More leaves after two distinct binary index primes

Write L(x) for the terminal-leaf count in the complete ordinary prime forest starting at x, with multiplicity and stopping primes 2 and 3. Write Ω(b) for the number of prime factors of b with multiplicity. Whenever odd m has two distinct prime divisors, every positive odd b satisfies

    L(2^(mb)+1) ≥ L(2^m+1)+2Ω(b).

For one further prime multiplier p≥5 the added quotient could have a single ordinary path only if m were a pure power of p. At p=3 the [index-three census](BinaryIndexThreeCensus.md) would force m in {1,3,5} or prime. Thus each new quotient has at least two ordinary leaves, and factoring b proves the displayed statement.

If an odd exponent a has two distinct prime factors at least five, L(2^a+1)≥2Ω(a). Choose these factors p,q first. If either is at least 17 then its first seed already has two leaves by the [whole-seed classification](BinarySinglePath.md), and the other prime quotient adds two. For distinct primes from 5,7,11,13 all six exponents 35,55,65,77,91,143 have a product of four ordinary nontrivial integers dividing the seed. The six factorizations and the full leaf-count bridge are checked, with no factorization of the remaining cofactor required.

## The individual mixed factor at fixed index eighteen

For any odd m≥5 prime to 3, put x=8^m, Y=(x²−x+1)/57. The forest at Y always has at least two ordinary leaves. At a prime m=q this is exactly Φ_(18q)(2). Write U=11520. Reducing x²−x+1 modulo 57U shows that Y is integral, is at least U, and equals either 1801 or 6409 modulo U. The check needs only m modulo 12 after m≥5. Write Y=U k+13321 in the first class or U k+17929 in the second. In the first class the five exact shifts have divisors 2,2,4,6,4 and end at 30k+35. In the second class the first shift divides by 2 and ends at 5760k+8965. Both outputs have a proper factor 5. Any single ordinary path would have to pass these steps.

The [Lean archive](mixed-exponent-and-eighteen.zip) includes the two leaf inequalities and the normalized quotient proof of this full index-eighteen census. The general [density theorem](MixedCyclotomicRankDensity.md) covers all fixed cyclotomic indices with a power-saving exceptional set.

The [full mixed prime grid](MixedPrimeGrid.md) now gives a two-leaf bound for every index 2·3^h·q^j with h≥2 and j≥1, and the summed bound for the entire binary source.
