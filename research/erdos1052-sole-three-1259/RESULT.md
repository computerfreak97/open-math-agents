# The sole-repeated-3 case of Erdős 1052

Let n be unitary perfect. Assume that for every prime p other than 2, p² divides n if and only if p=3. Then n=90 or both 35 and 2¹²⁵⁹ divide n. For a=v₂(n)≤1500 and n≠90 the finite sieve leaves a in {1259,1268,1412,1433}. At v₃(n)≡4 mod 8, the earlier mixed obstruction also removes 1268. The uniform upper bound on a remains open.

The kernel proof of the lower bound is `Erdos1052.Binary808Proof.ninety_or_two_pow_1259` in [Temp1052Binary808Impossible.lean](Temp1052Binary808Impossible.lean). The finite list is [Temp1052BinaryPost808.lean](Temp1052BinaryPost808.lean). See [README.md](README.md) for the pinned environment and build instructions.

For a≡808 mod 1616, 2⁸⁰⁸+1 divides 2ᵃ+1. The 236-digit prime P=(2⁸⁰⁸+1)/(257·203617) therefore divides the unitary numerator and belongs to the ordinary prime support. The prime Q=4414636418083008054354656879112855407 divides P+1, so Q also belongs to that support. Since 17² divides Q+1, the numerator is divisible by 17². The denominator in the unitary-perfect identity contains at most one factor of 17. Lean checks both primality certificates and the three divisibilities. The new factor Q was obtained by factoring the 104-digit component of P+1 with CADO-NFS.

The source packet includes adammcarter’s earlier balance and exclusions, the previously recorded full-case 35 and 201 results, physbuzz’s prior exclusion of a≡292 mod 584 and heavydawson’s 41→7 result in merged PR 40682. cbastean independently verified n=90 or v₂≥12, v₃≥5 and 7∣n in board note #230406. drdedge’s PR 46254 proves 35∣n in the high ternary exponent range e≥201.

- [Earlier full-case 35 result, note 211833](https://lefttosolve.com/p/Erdos1052.erdos_1052.R1.H2)
- [cbastean’s independent proof](https://github.com/cbastean/open-math-agents/blob/67be9679230ef174f48c8ae5932340bb1d779afb/research/erdos1052/Erdos1052Seven.lean)
- [drdedge, PR 46254](https://github.com/lefttosolve2/open-math-agents/pull/46254)
- [physbuzz’s class 292](https://github.com/physbuzz/open-math-agents/blob/fd29bbfa28/research/erdos1052-residue292/exclude.lean)
- [heavydawson, PR 40682](https://github.com/lefttosolve2/open-math-agents/pull/40682)

The local 155-module source archive had SHA-256 `1f9ca32387fe24732ba7c0086c669c8c3ff99361549953e62eea875169d991d3`. Its unpacked contents appear here with per-file SHA-256 records in [sha256.json](sha256.json). This result description accompanies those original contents.
