# Odd ternary exponents of unitary-perfect numbers

Let n be unitary-perfect, with 3 its only repeated odd prime. Write a=v₂(n), and assume e=v₃(n) is odd. Let r=Ω(e), counting prime factors with multiplicity. Let s be the terminal-three weight of the binary seed 2ᵃ+1. To compute terminal weights of an integer, add over its prime factors with multiplicity. A terminal factor 3 contributes one three, a terminal 2 contributes none, and an ordinary prime q>3 contributes the terminal weights of q+1.

## Lean results

* At most one prime factor of e, counting multiplicity, lies below 877. If present it belongs to {3,5,7,11,13,19}. Every odd composite e therefore has a prime divisor d≥877 with d<e.
* With t=bitlength(3ˢ), the inequality 625r²+260≤130t+1279r holds for every binary exponent. If r≥16, 17, or 18 then s≥706, 801, or 903, respectively. At a=1259, 1268, 1412, 1433 the respective upper bounds on r are 16, 16, 17, 17.
* If r≥4 then e<3ˢ, and if r≥6 then e²<3ˢ. For powers k=3,4,5,6,7, the respective conditions r≥9,11,13,15,17 imply eᵏ<3ˢ.
* Every odd composite e satisfies s≥16. The proof adds the initial cofactor and a proper companion. The latter has at least sixteen binary terminals for every odd base d≥877.

The physical terminal identity U(3ᵉ+1)=bitlength(3ˢ) connects these results. For a proper odd multiple f of an odd index d, the companion W=(3ᶠ+1)/(3ᵈ+1) satisfies 3ᵈ(3ᶠ⁻ᵈ−W)=W−1. Each new factor in e carries a companion index bound. Applying it to a factorisation in both orders makes the two products of predecessor indices multiply to eʳ⁻¹. A finite table bounds the initial charges when all but one prime multiplier are at least 877.

The source files beside this README are entry points. The archive contains the full source dependency closure, module order, and available replay logs. Its README gives the build command for Lean 4.33.1 and formal-conjectures revision 9097e2f90e66d2f6244209cb1c07f7120d17ec53. The final declarations report only propext, Classical.choice and Quot.sound.

## External computation

The external archive records the finite C++ screens that strengthen the odd-composite bound to s≥33. For any such proper base d, they give U((3ᵈ+1)/4)≥24 and U(W)≥26. Together with U(4)=2 this gives t≥52. The archive contains programs, logs, positive controls and replay instructions. These numerical bounds are external to the Lean proof. Independent unrestricted C++ and Python companion checks cover costs through 20.

## Prior work

The small-factor classification reuses adammcarter’s accepted 200/500/800 period tables, the odd-multiple exclusions for 359 and 487 in #8841, 499 in #10167, and 577 in #10290, and the earlier 801–1200 tables. Masselorc’s #214481 and ZenithRains’s #292468 established related whole-seed estimates of order s·3ˢ. The new proper-companion estimate applies separately at each predecessor index and controls multiplicity. The terminal-weight framework builds on IBaklanov, pwamsley2015, Masselorc and proxical. [359 and 487](https://github.com/lefttosolve2/open-math-agents/pull/8841) · [499](https://github.com/lefttosolve2/open-math-agents/pull/10167) · [577](https://github.com/lefttosolve2/open-math-agents/pull/10290)
