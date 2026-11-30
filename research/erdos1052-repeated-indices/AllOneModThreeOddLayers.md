# All prime-power binary layers with index prime 1 modulo 3

For a prime p≡1 modulo 3 and j≥1, consider Φ_(2p^j)(2)=(2^(p^j)+1)/(2^(p^(j−1))+1). Form its complete prime-factor forest of successive q+1, stopping at 2 and 3, with multiplicity. **This forest consists of a single nonempty path exactly when j=1 and p is 7 or 13.** In every other case it has at least two ordinary leaves. The result concerns the binary donor without any assumption on an ambient unitary-perfect number. In particular an odd binary exponent a=p^c with c≥1 supplies at least 2c leaves, with a deduction of one when p is 7 or 13, by factoring 2^a+1 into 3 times the c layers.

The Lean theorem `single_layer_exact` proves the full classification, and `every_high_odd_layer_forks` handles all j≥2. Its new second-rank step `plus_one_second_layer` applies more generally whenever the index p≥7 is odd and 1 modulo 3, even without primality. The complete source and replay logs are in all-one-mod-three-odd-layers.zip; the three theorem audits list propext, Classical.choice and Quot.sound.

## A short obstruction at the formerly unresolved second rank

Write X=2^p and A=(X^(p−1)−1)/(X+1), so Φ_(2p²)(2)=1+XA. The earlier exact-row lemma shows that a single path requires every 1+2^i A, 1≤i≤p, to be prime: here 3|A, so no row loses a factor of 3 while the halving proceeds.

Take d=(p+1)/2≥4. There is an ordinary prime q>3 dividing 2^d+1. For even d this number is 2 modulo 3; for odd d≥5 the earlier lemma gives (2^d+1)/3^v₃(2^d+1)>1. In either case 2 cannot divide it. Modulo q we have 2^(p+1)=1, hence X=1/2 and X^(p−1)=4. Thus A≡2 modulo q, where X+1≠0 since q>3. The row with i=d−1 is consequently zero modulo q, and strictly larger than q because A≥2^p−1 while q≤2^d+1. This rules out a single path at rank two for every such p.

Higher ranks use the earlier checked odd-index obstruction at 2(p−2)≤p². At rank one, every p≥17 is covered by the previously checked period m≡1 mod 2(p−2) at m=1. The two remaining cases are certified by the exact small binary path table. This algebraic argument supersedes the former finite approach that forced a hypothetical second-rank index above a 15,775-bit cutoff. Its 1,304-prime list remains available for arithmetic reference; the incomplete large Lean replay was retired when the unrestricted obstruction was proved.

The archive also contains `counted_subtrees`, `occurrence_product` and `ordinary_single_label_capacity`. They prove that the subtrees at all occurrences of a given label are disjoint as occurrences, that N_p(x)N_q(p)≤N_q(x) for every positive seed x, and that each ordinary support prime of a unitary-perfect number with only 3 repeated has at most one occurrence of any specified ordinary label in its full tree. These kernel statements supply the arithmetic interpretation of the written density estimates.
