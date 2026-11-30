# The index-three layers in the odd binary donor

For odd positive m put X=2^m and Y=(X²−X+1)/3. Thus 3Y is the factor of 2^(3m)+1 above 2^m+1. Y is odd and prime to 3. Factor Y into ordinary primes and continue from each q>3 with the ordinary factors of q+1. In Lean, singleOrEmpty means the forest is empty or consists of one path.

**The complete 3-power tower is classified.** With m=3^k, the forest at Y is singleOrEmpty exactly for k=0,1. The first forest is empty. The second is 19→5. Every rank from k=2 onward has at least two ordinary terminal leaves. Therefore the forest of 2^(3^c)+1 has at least 2c−3 leaves for c≥2.

**For arbitrary odd m**, singleOrEmpty implies m=1,3,5 or m is a prime congruent to 1 modulo 12. Each of the three small values actually works. At m=5 the path is 331→83→7. The remaining prime congruence class is a necessary condition.

The identity 3Y+X=X²+1 gives Y=1+((X−2)/3)(X+1). It also gives the exact square identity 4Y−1=3Z², where Z=(2^(m+1)−1)/3. The binary local coordinate therefore agrees with 1/3 to m digits. At m=3^k the ternary coordinate agrees with 1 to at least k+1 digits. This follows from 3^(k+1)|2^(3^k)+1 and the formula for Y. In the single-path test, add one and remove its exact binary and ternary powers. An integer larger than 5 and divisible by 5 cannot be a vertex on a single path.

At m≡3 mod 4, Y≡4 mod 5. The first shift gives the proper factor 5 for every such m≥7. For even k≥12, start the local coordinates at (1/3,1) and the residue mod 5 at 1. The exact finite orbit reaches zero modulo 5 after thirteen shifts, spending 23 binary and 12 ternary digits. The five remaining positive even ranks 2,4,6,8,10 have proper factors 23,1459,17497,991,113 at depths 2,0,0,1,2, respectively. These exact integer certificates passed Lean. For m≡5 mod 12 and m≥17, one instead starts with ternary coordinate 1/4 to two digits, and reaches a proper factor 5 after four shifts. Indeed X≡5 mod 9 forces Y≡7 mod 9 by the quadratic formula for Y.

If m is odd composite and has a multiplier t coprime to 6, write m=st with s≥3 and t>1. The smaller ordinary block Y(s) properly divides Y(m). Modulo 3Y(s), the base 2^s satisfies x²−x+1=0, hence x^6=1. As t≡±1 mod 6, the same quadratic vanishes at x^t. Cancelling the 3 gives the divisor, and strict growth makes it proper. The only other odd composite base exponents are the pure powers of 3 already classified.

For every odd prime p≥5 and every odd m, a single ordinary path in (2^(mp)+1)/(2^m+1) requires m to be a pure power of p, including p^0=1. Indeed removing the prime-to-p multiplier from m leaves a proper nontrivial quotient divisor if that multiplier exceeds one. At prime p≡1 mod 3 the full iff is now proved for arbitrary odd m. The only pairs (m,p) are (1,7) and (1,13).

The older complete [binary single-path census](BinarySinglePath.md) concerned the whole seed 2^a+1. The shifted quotient here removes the full lower seed and the single new factor 3. The F23 project’s fixed early-fork calculation uses the different binary base exponent 2^23·3^j and extra odd stopping primes. [Lean sources and replay order](binary-three-index-census.zip).
