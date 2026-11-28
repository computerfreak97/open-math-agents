import Temp1052BinaryMixed
import Temp1052Prime808EcppR00
namespace Erdos1052.BinaryCofactors
open OMA.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1
set_option exponentiation.threshold 4000
set_option maxHeartbeats 1500000
def root : ℕ := 32620404246349567567897263943156917575014962009583386575598243505724144849756240306689448243365388666399871497353989473029054247006210914150143662551409366505586169462920432747430960900775322463110962066796058842130208095113376035841953
def C104 : ℕ := 35803181525893720776795492351711664260872620693245655425362678294286566398492342080673171349204627426431
def C132 : ℕ := 455551753449029491436672448688685350039958107043238227174305298114183146586071129425741681848328856255589440336140835237787506997167
theorem rootPrime : Nat.Prime root := Erdos1052.BinaryRootCert.primeRow00
theorem factor_identity : root+1=2*C104*C132 := by decide +kernel
theorem pairCoprime : Nat.Coprime C104 C132 := by decide +kernel

theorem member {a e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^a+1)*(1+3^e)*∏p∈P,(p+1)=2^(a+1)*3^e*∏p∈P,p) (ha : a%1616=808) : root∈P := by
  have hd : 2^808+1∣2^a+1 := by simpa [add_comm] using one_add_pow_dvd_of_odd_mul (z:=2) (e0:=808) ha
  obtain ⟨_,seed,_,_,_,_,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  exact seed root rootPrime (by decide +kernel) (by decide +kernel) ((by decide +kernel : root∣2^808+1).trans hd)
#print axioms member
end Erdos1052.BinaryCofactors
