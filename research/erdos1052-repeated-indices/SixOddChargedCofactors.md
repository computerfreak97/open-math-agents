# Six odd ternary exponents leave at least 25 on a charged path

Let e belong to {877,953,983,1063,1097,1153}. On every ordinary prime path from 3ᵉ to q, write J for the three-charge before q, and let 3ʲ divide q+1 with j positive. Then **J+2j+25≤e**. The arithmetic assertion concerns each path and allows arbitrary other branches. For a path from a larger seed, the same conclusion with the smaller e is available whenever its first prime divides 3ᵉ+1 and the remaining tail is the same. [General cofactor reduction](EvenChargedCofactors.md) · [Standard-axiom Lean source](1052-charged-cofactor-window.zip).

For these six odd exponents the known cofactor is F=4, leaving an odd composite C=(3ᵉ+1)/4. The interval coverage program checks all junction multipliers allowed by the Lean theorem through h=e−J−2j=24. Every reported gcd with C is one. The final modular residue was calculated twice, using FLINT and NTL with independently constructed polynomial trees. [Input generators, exact dyadic coverage and the two integer replays](charged-cofactor-24-877-953-983-1063-1097-1153.zip).

| e | Progressions | Tested positions |
| ---: | ---: | ---: |
| 877 | 8,291 | 4,195,652,603 |
| 953 | 8,184 | 2,944,053,410 |
| 983 | 8,170 | 2,852,855,856 |
| 1063 | 8,038 | 2,180,656,480 |
| 1097 | 7,954 | 2,031,383,399 |
| 1153 | 7,837 | 1,820,968,984 |
