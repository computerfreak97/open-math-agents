import Temp1052BinaryBalanceBridge
import Temp1052BinaryBatch010
import Temp1052BinaryBatch011
import Temp1052BinaryBatch012
import Temp1052BinaryBatch013
import Temp1052BinaryBatch014
import Temp1052BinaryBatch015
import Temp1052BinaryBatch016
import Temp1052BinaryBatch017
import Temp1052BinaryBatch018
import Temp1052BinaryBatch019
import Temp1052BinaryBatch020
import Temp1052BinaryBatch021
import Temp1052BinaryBatch022
import Temp1052BinaryBatch023
import Temp1052BinaryBatch024
import Temp1052BinaryBatch025
import Temp1052BinaryBatch026
import Temp1052BinaryBatch027
import Temp1052BinaryBatch028
import Temp1052BinaryBatch029
import Temp1052BinaryBatch030
import Temp1052BinaryBatch031
import Temp1052BinaryBatch032
import Temp1052BinaryBatch033
import Temp1052BinaryBatch034
import Temp1052BinaryBatch035
import Temp1052BinaryBatch036
import Temp1052BinaryBatch037
import Temp1052BinaryBatch038
import Temp1052BinaryBatch039
import Temp1052BinaryBatch040
import Temp1052BinaryBatch041
import Temp1052BinaryBatch042
import Temp1052BinaryBatch043
import Temp1052BinaryBatch044
import Temp1052BinaryBatch045
import Temp1052BinaryBatch046
import Temp1052BinaryBatch047
import Temp1052BinaryBatch048
import Temp1052BinaryBatch049
import Temp1052BinaryBatch050
import Temp1052BinaryBatch051
import Temp1052BinaryBatch052
import Temp1052BinaryBatch053
import Temp1052BinaryBatch054
import Temp1052BinaryBatch055
import Temp1052BinaryBatch056
import Temp1052BinaryBatch057
import Temp1052BinaryBatch058
import Temp1052BinaryBatch059
import Temp1052BinaryBatch060
import Temp1052BinaryBatch061
import Temp1052BinaryBatch062
import Temp1052BinaryBatch063
import Temp1052BinaryBatch064
import Temp1052BinaryBatch065
import Temp1052BinaryBatch066
import Temp1052BinaryBatch067
import Temp1052BinaryBatch068
import Temp1052BinaryBatch069
import Temp1052BinaryBatch070
import Temp1052BinaryBatch071
import Temp1052BinaryBatch072
import Temp1052BinaryBatch073
import Temp1052BinaryBatch074
import Temp1052ThirtyFive
/-! Extension of the 2-adic lower bound using the binary period exclusions. -/
namespace Erdos1052.BinarySieve
open Erdos1052.SmallABudget
open OMA.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1
set_option maxRecDepth 18000
set_option maxHeartbeats 3000000
private theorem old_0_ok {a e : ℕ} {P : Finset ℕ} (hp : ∀ p ∈ P, p.Prime ∧ p ≠ 2)
    (E : (2^a+1)*(1+3^e)*∏p∈P,(p+1) = 2^(a+1)*3^e*∏p∈P,p) : ∀ d ∈ residues0, a%(2*d) ≠ d := by
  have prior := OMA.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1_H1_R1.core3_two_adic_residues hp E
  intro d h
  simp only [residues0,List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact prior.1
  · exact prior.2.1
  · exact prior.2.2.1
  · exact prior.2.2.2.1
  · exact prior.2.2.2.2.1
  · exact prior.2.2.2.2.2.1
  · exact prior.2.2.2.2.2.2.1
  · exact prior.2.2.2.2.2.2.2.1
  · exact prior.2.2.2.2.2.2.2.2.1
  · exact prior.2.2.2.2.2.2.2.2.2.1
  · exact prior.2.2.2.2.2.2.2.2.2.2.1
  · exact prior.2.2.2.2.2.2.2.2.2.2.2.1
  · exact prior.2.2.2.2.2.2.2.2.2.2.2.2.1
  · exact prior.2.2.2.2.2.2.2.2.2.2.2.2.2.1
  · exact prior.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
  · exact prior.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
  · exact prior.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
  · exact prior.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
  · exact prior.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
  · exact prior.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
  · exact prior.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
  · exact prior.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
  · exact prior.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
  · exact prior.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
  · exact prior.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
  · exact prior.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
  · exact prior.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
  · exact prior.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
  · exact prior.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
  · exact prior.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
  · exact prior.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
  · exact prior.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
  · exact prior.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
  · exact prior.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
  · exact prior.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
  · exact prior.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
  · exact prior.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
  · exact prior.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
  · exact prior.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
  · exact prior.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
  · exact prior.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
  · exact prior.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
  · exact prior.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
  · exact prior.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
  · exact prior.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
  · exact prior.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
  · exact prior.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
  · exact prior.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
  · exact prior.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
  · exact prior.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
  · exact prior.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
  · exact prior.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
  · exact prior.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
  · exact prior.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
  · exact prior.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
  · exact prior.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
  · exact prior.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
  · exact prior.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
  · exact prior.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
  · exact prior.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
  · exact prior.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
  · exact prior.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
  · exact prior.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
  · exact prior.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
  · exact prior.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
  · exact prior.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
  · exact prior.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
  · exact prior.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
  · exact prior.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2
private theorem old_1_ok {a e : ℕ} {P : Finset ℕ} (hp : ∀ p ∈ P, p.Prime ∧ p ≠ 2)
    (E : (2^a+1)*(1+3^e)*∏p∈P,(p+1) = 2^(a+1)*3^e*∏p∈P,p) : ∀ d ∈ residues1, a%(2*d) ≠ d := by
  have prior := OMA.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1_H1_R1_H3_R1_H1_R1_H1_R1.two_residues_U hp E
  intro d h
  simp only [residues1,List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact prior.1
  · exact prior.2.1
  · exact prior.2.2.1
  · exact prior.2.2.2.1
  · exact prior.2.2.2.2.1
  · exact prior.2.2.2.2.2.1
  · exact prior.2.2.2.2.2.2.1
  · exact prior.2.2.2.2.2.2.2.1
  · exact prior.2.2.2.2.2.2.2.2.1
  · exact prior.2.2.2.2.2.2.2.2.2.1
  · exact prior.2.2.2.2.2.2.2.2.2.2.1
  · exact prior.2.2.2.2.2.2.2.2.2.2.2.1
  · exact prior.2.2.2.2.2.2.2.2.2.2.2.2.1
  · exact prior.2.2.2.2.2.2.2.2.2.2.2.2.2.1
  · exact prior.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
  · exact prior.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
  · exact prior.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
  · exact prior.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
  · exact prior.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
  · exact prior.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
  · exact prior.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
  · exact prior.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
  · exact prior.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
  · exact prior.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
  · exact prior.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
  · exact prior.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
  · exact prior.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
  · exact prior.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
  · exact prior.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
  · exact prior.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
  · exact prior.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
  · exact prior.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
  · exact prior.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
  · exact prior.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
  · exact prior.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
  · exact prior.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
  · exact prior.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
  · exact prior.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
  · exact prior.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
  · exact prior.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
  · exact prior.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
  · exact prior.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
  · exact prior.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
  · exact prior.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
  · exact prior.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
  · exact prior.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
  · exact prior.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
  · exact prior.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
  · exact prior.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
  · exact prior.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
  · exact prior.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
  · exact prior.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
  · exact prior.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
  · exact prior.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2
private theorem appendValid {m : ℕ} {xs ys : List ℕ}
    (hx : ∀d∈xs,m%(2*d)≠d) (hy : ∀d∈ys,m%(2*d)≠d) :
    ∀d∈xs++ys,m%(2*d)≠d := by
  intro d hd;rcases List.mem_append.mp hd with h|h
  · exact hx d h
  · exact hy d h
private def fresh10 : List ℕ := [202, 206, 208, 209, 211, 212, 214, 218]
private theorem ok10 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : ∀d∈fresh10,m%(2*d)≠d := by
  intro d h
  simp only [fresh10,List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact Batch10.excludes_202 hp E
  · exact Batch10.excludes_206 hp E
  · exact Batch10.excludes_208 hp E
  · exact Batch10.excludes_209 hp E
  · exact Batch10.excludes_211 hp E
  · exact Batch10.excludes_212 hp E
  · exact Batch10.excludes_214 hp E
  · exact Batch10.excludes_218 hp E
private def fresh11 : List ℕ := [221, 223, 226, 227, 229, 232, 233, 236, 239]
private theorem ok11 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : ∀d∈fresh11,m%(2*d)≠d := by
  intro d h
  simp only [fresh11,List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact Batch11.excludes_221 hp E
  · exact Batch11.excludes_223 hp E
  · exact Batch11.excludes_226 hp E
  · exact Batch11.excludes_227 hp E
  · exact Batch11.excludes_229 hp E
  · exact Batch11.excludes_232 hp E
  · exact Batch11.excludes_233 hp E
  · exact Batch11.excludes_236 hp E
  · exact Batch11.excludes_239 hp E
private def fresh12 : List ℕ := [241, 244, 247, 248, 251, 253, 254, 256, 257]
private theorem ok12 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : ∀d∈fresh12,m%(2*d)≠d := by
  intro d h
  simp only [fresh12,List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact Batch12.excludes_241 hp E
  · exact Batch12.excludes_244 hp E
  · exact Batch12.excludes_247 hp E
  · exact Batch12.excludes_248 hp E
  · exact Batch12.excludes_251 hp E
  · exact Batch12.excludes_253 hp E
  · exact Batch12.excludes_254 hp E
  · exact Batch12.excludes_256 hp E
  · exact Batch12.excludes_257 hp E
private def fresh13 : List ℕ := [262, 263, 268, 269, 271, 272, 274, 277, 278]
private theorem ok13 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : ∀d∈fresh13,m%(2*d)≠d := by
  intro d h
  simp only [fresh13,List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact Batch13.excludes_262 hp E
  · exact Batch13.excludes_263 hp E
  · exact Batch13.excludes_268 hp E
  · exact Batch13.excludes_269 hp E
  · exact Batch13.excludes_271 hp E
  · exact Batch13.excludes_272 hp E
  · exact Batch13.excludes_274 hp E
  · exact Batch13.excludes_277 hp E
  · exact Batch13.excludes_278 hp E
private def fresh14 : List ℕ := [281, 283, 284, 289, 292, 293, 296, 298, 299]
private theorem ok14 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : ∀d∈fresh14,m%(2*d)≠d := by
  intro d h
  simp only [fresh14,List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact Batch14.excludes_281 hp E
  · exact Batch14.excludes_283 hp E
  · exact Batch14.excludes_284 hp E
  · exact Batch14.excludes_289 hp E
  · exact Batch14.excludes_292 hp E
  · exact Batch14.excludes_293 hp E
  · exact Batch14.excludes_296 hp E
  · exact Batch14.excludes_298 hp E
  · exact Batch14.excludes_299 hp E
private def fresh15 : List ℕ := [302, 304, 307, 311, 313, 314, 316, 317]
private theorem ok15 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : ∀d∈fresh15,m%(2*d)≠d := by
  intro d h
  simp only [fresh15,List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact Batch15.excludes_302 hp E
  · exact Batch15.excludes_304 hp E
  · exact Batch15.excludes_307 hp E
  · exact Batch15.excludes_311 hp E
  · exact Batch15.excludes_313 hp E
  · exact Batch15.excludes_314 hp E
  · exact Batch15.excludes_316 hp E
  · exact Batch15.excludes_317 hp E
private def fresh16 : List ℕ := [323, 326, 328, 331, 332, 334, 337]
private theorem ok16 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : ∀d∈fresh16,m%(2*d)≠d := by
  intro d h
  simp only [fresh16,List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact Batch16.excludes_323 hp E
  · exact Batch16.excludes_326 hp E
  · exact Batch16.excludes_328 hp E
  · exact Batch16.excludes_331 hp E
  · exact Batch16.excludes_332 hp E
  · exact Batch16.excludes_334 hp E
  · exact Batch16.excludes_337 hp E
private def fresh17 : List ℕ := [344, 346, 347, 349, 353, 356, 358, 359]
private theorem ok17 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : ∀d∈fresh17,m%(2*d)≠d := by
  intro d h
  simp only [fresh17,List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact Batch17.excludes_344 hp E
  · exact Batch17.excludes_346 hp E
  · exact Batch17.excludes_347 hp E
  · exact Batch17.excludes_349 hp E
  · exact Batch17.excludes_353 hp E
  · exact Batch17.excludes_356 hp E
  · exact Batch17.excludes_358 hp E
  · exact Batch17.excludes_359 hp E
private def fresh18 : List ℕ := [361, 362, 367, 368, 373, 376, 379]
private theorem ok18 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : ∀d∈fresh18,m%(2*d)≠d := by
  intro d h
  simp only [fresh18,List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact Batch18.excludes_361 hp E
  · exact Batch18.excludes_362 hp E
  · exact Batch18.excludes_367 hp E
  · exact Batch18.excludes_368 hp E
  · exact Batch18.excludes_373 hp E
  · exact Batch18.excludes_376 hp E
  · exact Batch18.excludes_379 hp E
private def fresh19 : List ℕ := [382, 383, 386, 388, 389, 391, 394, 397, 398]
private theorem ok19 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : ∀d∈fresh19,m%(2*d)≠d := by
  intro d h
  simp only [fresh19,List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact Batch19.excludes_382 hp E
  · exact Batch19.excludes_383 hp E
  · exact Batch19.excludes_386 hp E
  · exact Batch19.excludes_388 hp E
  · exact Batch19.excludes_389 hp E
  · exact Batch19.excludes_391 hp E
  · exact Batch19.excludes_394 hp E
  · exact Batch19.excludes_397 hp E
  · exact Batch19.excludes_398 hp E
private def fresh20 : List ℕ := [401, 404, 409, 412, 419]
private theorem ok20 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : ∀d∈fresh20,m%(2*d)≠d := by
  intro d h
  simp only [fresh20,List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with rfl|rfl|rfl|rfl|rfl
  · exact Batch20.excludes_401 hp E
  · exact Batch20.excludes_404 hp E
  · exact Batch20.excludes_409 hp E
  · exact Batch20.excludes_412 hp E
  · exact Batch20.excludes_419 hp E
private def fresh21 : List ℕ := [421, 422, 424, 428, 431, 433, 436, 437, 439]
private theorem ok21 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : ∀d∈fresh21,m%(2*d)≠d := by
  intro d h
  simp only [fresh21,List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact Batch21.excludes_421 hp E
  · exact Batch21.excludes_422 hp E
  · exact Batch21.excludes_424 hp E
  · exact Batch21.excludes_428 hp E
  · exact Batch21.excludes_431 hp E
  · exact Batch21.excludes_433 hp E
  · exact Batch21.excludes_436 hp E
  · exact Batch21.excludes_437 hp E
  · exact Batch21.excludes_439 hp E
private def fresh22 : List ℕ := [443, 446, 449, 452, 454, 457, 458]
private theorem ok22 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : ∀d∈fresh22,m%(2*d)≠d := by
  intro d h
  simp only [fresh22,List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact Batch22.excludes_443 hp E
  · exact Batch22.excludes_446 hp E
  · exact Batch22.excludes_449 hp E
  · exact Batch22.excludes_452 hp E
  · exact Batch22.excludes_454 hp E
  · exact Batch22.excludes_457 hp E
  · exact Batch22.excludes_458 hp E
private def fresh23 : List ℕ := [461, 463, 464, 466, 467, 472, 478, 479]
private theorem ok23 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : ∀d∈fresh23,m%(2*d)≠d := by
  intro d h
  simp only [fresh23,List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact Batch23.excludes_461 hp E
  · exact Batch23.excludes_463 hp E
  · exact Batch23.excludes_464 hp E
  · exact Batch23.excludes_466 hp E
  · exact Batch23.excludes_467 hp E
  · exact Batch23.excludes_472 hp E
  · exact Batch23.excludes_478 hp E
  · exact Batch23.excludes_479 hp E
private def fresh24 : List ℕ := [482, 487, 488, 491, 496, 499]
private theorem ok24 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : ∀d∈fresh24,m%(2*d)≠d := by
  intro d h
  simp only [fresh24,List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with rfl|rfl|rfl|rfl|rfl|rfl
  · exact Batch24.excludes_482 hp E
  · exact Batch24.excludes_487 hp E
  · exact Batch24.excludes_488 hp E
  · exact Batch24.excludes_491 hp E
  · exact Batch24.excludes_496 hp E
  · exact Batch24.excludes_499 hp E
private def fresh25 : List ℕ := [502, 503, 508, 509, 512, 514]
private theorem ok25 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : ∀d∈fresh25,m%(2*d)≠d := by
  intro d h
  simp only [fresh25,List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with rfl|rfl|rfl|rfl|rfl|rfl
  · exact Batch25.excludes_502 hp E
  · exact Batch25.excludes_503 hp E
  · exact Batch25.excludes_508 hp E
  · exact Batch25.excludes_509 hp E
  · exact Batch25.excludes_512 hp E
  · exact Batch25.excludes_514 hp E
private def fresh26 : List ℕ := [521, 523, 524, 526, 529, 536, 538]
private theorem ok26 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : ∀d∈fresh26,m%(2*d)≠d := by
  intro d h
  simp only [fresh26,List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact Batch26.excludes_521 hp E
  · exact Batch26.excludes_523 hp E
  · exact Batch26.excludes_524 hp E
  · exact Batch26.excludes_526 hp E
  · exact Batch26.excludes_529 hp E
  · exact Batch26.excludes_536 hp E
  · exact Batch26.excludes_538 hp E
private def fresh27 : List ℕ := [541, 542, 547, 548, 554, 556, 557]
private theorem ok27 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : ∀d∈fresh27,m%(2*d)≠d := by
  intro d h
  simp only [fresh27,List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact Batch27.excludes_541 hp E
  · exact Batch27.excludes_542 hp E
  · exact Batch27.excludes_547 hp E
  · exact Batch27.excludes_548 hp E
  · exact Batch27.excludes_554 hp E
  · exact Batch27.excludes_556 hp E
  · exact Batch27.excludes_557 hp E
private def fresh28 : List ℕ := [562, 563, 566, 568, 569, 571, 577]
private theorem ok28 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : ∀d∈fresh28,m%(2*d)≠d := by
  intro d h
  simp only [fresh28,List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact Batch28.excludes_562 hp E
  · exact Batch28.excludes_563 hp E
  · exact Batch28.excludes_566 hp E
  · exact Batch28.excludes_568 hp E
  · exact Batch28.excludes_569 hp E
  · exact Batch28.excludes_571 hp E
  · exact Batch28.excludes_577 hp E
private def fresh29 : List ℕ := [584, 586, 587, 592, 593, 596, 599]
private theorem ok29 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : ∀d∈fresh29,m%(2*d)≠d := by
  intro d h
  simp only [fresh29,List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact Batch29.excludes_584 hp E
  · exact Batch29.excludes_586 hp E
  · exact Batch29.excludes_587 hp E
  · exact Batch29.excludes_592 hp E
  · exact Batch29.excludes_593 hp E
  · exact Batch29.excludes_596 hp E
  · exact Batch29.excludes_599 hp E
private def fresh30 : List ℕ := [601, 604, 607, 613, 614, 617, 619]
private theorem ok30 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : ∀d∈fresh30,m%(2*d)≠d := by
  intro d h
  simp only [fresh30,List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact Batch30.excludes_601 hp E
  · exact Batch30.excludes_604 hp E
  · exact Batch30.excludes_607 hp E
  · exact Batch30.excludes_613 hp E
  · exact Batch30.excludes_614 hp E
  · exact Batch30.excludes_617 hp E
  · exact Batch30.excludes_619 hp E
private def fresh31 : List ℕ := [622, 626, 628, 631, 632, 634]
private theorem ok31 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : ∀d∈fresh31,m%(2*d)≠d := by
  intro d h
  simp only [fresh31,List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with rfl|rfl|rfl|rfl|rfl|rfl
  · exact Batch31.excludes_622 hp E
  · exact Batch31.excludes_626 hp E
  · exact Batch31.excludes_628 hp E
  · exact Batch31.excludes_631 hp E
  · exact Batch31.excludes_632 hp E
  · exact Batch31.excludes_634 hp E
private def fresh32 : List ℕ := [641, 643, 647, 652, 653, 656, 659]
private theorem ok32 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : ∀d∈fresh32,m%(2*d)≠d := by
  intro d h
  simp only [fresh32,List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact Batch32.excludes_641 hp E
  · exact Batch32.excludes_643 hp E
  · exact Batch32.excludes_647 hp E
  · exact Batch32.excludes_652 hp E
  · exact Batch32.excludes_653 hp E
  · exact Batch32.excludes_656 hp E
  · exact Batch32.excludes_659 hp E
private def fresh33 : List ℕ := [661, 662, 664, 668, 673, 674, 677]
private theorem ok33 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : ∀d∈fresh33,m%(2*d)≠d := by
  intro d h
  simp only [fresh33,List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact Batch33.excludes_661 hp E
  · exact Batch33.excludes_662 hp E
  · exact Batch33.excludes_664 hp E
  · exact Batch33.excludes_668 hp E
  · exact Batch33.excludes_673 hp E
  · exact Batch33.excludes_674 hp E
  · exact Batch33.excludes_677 hp E
private def fresh34 : List ℕ := [683, 688, 691, 692, 694, 698]
private theorem ok34 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : ∀d∈fresh34,m%(2*d)≠d := by
  intro d h
  simp only [fresh34,List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with rfl|rfl|rfl|rfl|rfl|rfl
  · exact Batch34.excludes_683 hp E
  · exact Batch34.excludes_688 hp E
  · exact Batch34.excludes_691 hp E
  · exact Batch34.excludes_692 hp E
  · exact Batch34.excludes_694 hp E
  · exact Batch34.excludes_698 hp E
private def fresh35 : List ℕ := [701, 706, 709, 712, 716, 718, 719]
private theorem ok35 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : ∀d∈fresh35,m%(2*d)≠d := by
  intro d h
  simp only [fresh35,List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact Batch35.excludes_701 hp E
  · exact Batch35.excludes_706 hp E
  · exact Batch35.excludes_709 hp E
  · exact Batch35.excludes_712 hp E
  · exact Batch35.excludes_716 hp E
  · exact Batch35.excludes_718 hp E
  · exact Batch35.excludes_719 hp E
private def fresh36 : List ℕ := [724, 727, 733, 734, 739]
private theorem ok36 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : ∀d∈fresh36,m%(2*d)≠d := by
  intro d h
  simp only [fresh36,List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with rfl|rfl|rfl|rfl|rfl
  · exact Batch36.excludes_724 hp E
  · exact Batch36.excludes_727 hp E
  · exact Batch36.excludes_733 hp E
  · exact Batch36.excludes_734 hp E
  · exact Batch36.excludes_739 hp E
private def fresh37 : List ℕ := [743, 746, 751, 752, 757, 758]
private theorem ok37 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : ∀d∈fresh37,m%(2*d)≠d := by
  intro d h
  simp only [fresh37,List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with rfl|rfl|rfl|rfl|rfl|rfl
  · exact Batch37.excludes_743 hp E
  · exact Batch37.excludes_746 hp E
  · exact Batch37.excludes_751 hp E
  · exact Batch37.excludes_752 hp E
  · exact Batch37.excludes_757 hp E
  · exact Batch37.excludes_758 hp E
private def fresh38 : List ℕ := [761, 764, 766, 769, 772, 773, 776, 778]
private theorem ok38 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : ∀d∈fresh38,m%(2*d)≠d := by
  intro d h
  simp only [fresh38,List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact Batch38.excludes_761 hp E
  · exact Batch38.excludes_764 hp E
  · exact Batch38.excludes_766 hp E
  · exact Batch38.excludes_769 hp E
  · exact Batch38.excludes_772 hp E
  · exact Batch38.excludes_773 hp E
  · exact Batch38.excludes_776 hp E
  · exact Batch38.excludes_778 hp E
private def fresh39 : List ℕ := [787, 788, 794, 796, 797]
private theorem ok39 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : ∀d∈fresh39,m%(2*d)≠d := by
  intro d h
  simp only [fresh39,List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with rfl|rfl|rfl|rfl|rfl
  · exact Batch39.excludes_787 hp E
  · exact Batch39.excludes_788 hp E
  · exact Batch39.excludes_794 hp E
  · exact Batch39.excludes_796 hp E
  · exact Batch39.excludes_797 hp E
private def fresh40 : List ℕ := [802, 809, 811, 818]
private theorem ok40 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : ∀d∈fresh40,m%(2*d)≠d := by
  intro d h
  simp only [fresh40,List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with rfl|rfl|rfl|rfl
  · exact Batch40.excludes_802 hp E
  · exact Batch40.excludes_809 hp E
  · exact Batch40.excludes_811 hp E
  · exact Batch40.excludes_818 hp E
private def fresh41 : List ℕ := [821, 823, 824, 827, 829, 838, 839]
private theorem ok41 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : ∀d∈fresh41,m%(2*d)≠d := by
  intro d h
  simp only [fresh41,List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact Batch41.excludes_821 hp E
  · exact Batch41.excludes_823 hp E
  · exact Batch41.excludes_824 hp E
  · exact Batch41.excludes_827 hp E
  · exact Batch41.excludes_829 hp E
  · exact Batch41.excludes_838 hp E
  · exact Batch41.excludes_839 hp E
private def fresh42 : List ℕ := [842, 844, 848, 853, 856, 857, 859]
private theorem ok42 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : ∀d∈fresh42,m%(2*d)≠d := by
  intro d h
  simp only [fresh42,List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact Batch42.excludes_842 hp E
  · exact Batch42.excludes_844 hp E
  · exact Batch42.excludes_848 hp E
  · exact Batch42.excludes_853 hp E
  · exact Batch42.excludes_856 hp E
  · exact Batch42.excludes_857 hp E
  · exact Batch42.excludes_859 hp E
private def fresh43 : List ℕ := [862, 863, 866, 872, 877, 878]
private theorem ok43 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : ∀d∈fresh43,m%(2*d)≠d := by
  intro d h
  simp only [fresh43,List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with rfl|rfl|rfl|rfl|rfl|rfl
  · exact Batch43.excludes_862 hp E
  · exact Batch43.excludes_863 hp E
  · exact Batch43.excludes_866 hp E
  · exact Batch43.excludes_872 hp E
  · exact Batch43.excludes_877 hp E
  · exact Batch43.excludes_878 hp E
private def fresh44 : List ℕ := [881, 883, 886, 887, 892, 898]
private theorem ok44 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : ∀d∈fresh44,m%(2*d)≠d := by
  intro d h
  simp only [fresh44,List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with rfl|rfl|rfl|rfl|rfl|rfl
  · exact Batch44.excludes_881 hp E
  · exact Batch44.excludes_883 hp E
  · exact Batch44.excludes_886 hp E
  · exact Batch44.excludes_887 hp E
  · exact Batch44.excludes_892 hp E
  · exact Batch44.excludes_898 hp E
private def fresh45 : List ℕ := [904, 907, 908, 911, 914, 916, 919]
private theorem ok45 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : ∀d∈fresh45,m%(2*d)≠d := by
  intro d h
  simp only [fresh45,List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact Batch45.excludes_904 hp E
  · exact Batch45.excludes_907 hp E
  · exact Batch45.excludes_908 hp E
  · exact Batch45.excludes_911 hp E
  · exact Batch45.excludes_914 hp E
  · exact Batch45.excludes_916 hp E
  · exact Batch45.excludes_919 hp E
private def fresh46 : List ℕ := [922, 926, 929, 932, 934, 937]
private theorem ok46 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : ∀d∈fresh46,m%(2*d)≠d := by
  intro d h
  simp only [fresh46,List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with rfl|rfl|rfl|rfl|rfl|rfl
  · exact Batch46.excludes_922 hp E
  · exact Batch46.excludes_926 hp E
  · exact Batch46.excludes_929 hp E
  · exact Batch46.excludes_932 hp E
  · exact Batch46.excludes_934 hp E
  · exact Batch46.excludes_937 hp E
private def fresh47 : List ℕ := [941, 944, 947, 953, 956, 958]
private theorem ok47 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : ∀d∈fresh47,m%(2*d)≠d := by
  intro d h
  simp only [fresh47,List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with rfl|rfl|rfl|rfl|rfl|rfl
  · exact Batch47.excludes_941 hp E
  · exact Batch47.excludes_944 hp E
  · exact Batch47.excludes_947 hp E
  · exact Batch47.excludes_953 hp E
  · exact Batch47.excludes_956 hp E
  · exact Batch47.excludes_958 hp E
private def fresh48 : List ℕ := [964, 967, 971, 974, 976, 977]
private theorem ok48 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : ∀d∈fresh48,m%(2*d)≠d := by
  intro d h
  simp only [fresh48,List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with rfl|rfl|rfl|rfl|rfl|rfl
  · exact Batch48.excludes_964 hp E
  · exact Batch48.excludes_967 hp E
  · exact Batch48.excludes_971 hp E
  · exact Batch48.excludes_974 hp E
  · exact Batch48.excludes_976 hp E
  · exact Batch48.excludes_977 hp E
private def fresh49 : List ℕ := [982, 983, 991, 997, 998]
private theorem ok49 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : ∀d∈fresh49,m%(2*d)≠d := by
  intro d h
  simp only [fresh49,List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with rfl|rfl|rfl|rfl|rfl
  · exact Batch49.excludes_982 hp E
  · exact Batch49.excludes_983 hp E
  · exact Batch49.excludes_991 hp E
  · exact Batch49.excludes_997 hp E
  · exact Batch49.excludes_998 hp E
private def fresh50 : List ℕ := [1004, 1006, 1009, 1013, 1016, 1018, 1019]
private theorem ok50 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : ∀d∈fresh50,m%(2*d)≠d := by
  intro d h
  simp only [fresh50,List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact Batch50.excludes_1004 hp E
  · exact Batch50.excludes_1006 hp E
  · exact Batch50.excludes_1009 hp E
  · exact Batch50.excludes_1013 hp E
  · exact Batch50.excludes_1016 hp E
  · exact Batch50.excludes_1018 hp E
  · exact Batch50.excludes_1019 hp E
private def fresh51 : List ℕ := [1021, 1024, 1028, 1031, 1033, 1039]
private theorem ok51 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : ∀d∈fresh51,m%(2*d)≠d := by
  intro d h
  simp only [fresh51,List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with rfl|rfl|rfl|rfl|rfl|rfl
  · exact Batch51.excludes_1021 hp E
  · exact Batch51.excludes_1024 hp E
  · exact Batch51.excludes_1028 hp E
  · exact Batch51.excludes_1031 hp E
  · exact Batch51.excludes_1033 hp E
  · exact Batch51.excludes_1039 hp E
private def fresh52 : List ℕ := [1042, 1046, 1048, 1049, 1051, 1052]
private theorem ok52 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : ∀d∈fresh52,m%(2*d)≠d := by
  intro d h
  simp only [fresh52,List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with rfl|rfl|rfl|rfl|rfl|rfl
  · exact Batch52.excludes_1042 hp E
  · exact Batch52.excludes_1046 hp E
  · exact Batch52.excludes_1048 hp E
  · exact Batch52.excludes_1049 hp E
  · exact Batch52.excludes_1051 hp E
  · exact Batch52.excludes_1052 hp E
private def fresh53 : List ℕ := [1061, 1063, 1069, 1072, 1076]
private theorem ok53 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : ∀d∈fresh53,m%(2*d)≠d := by
  intro d h
  simp only [fresh53,List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with rfl|rfl|rfl|rfl|rfl
  · exact Batch53.excludes_1061 hp E
  · exact Batch53.excludes_1063 hp E
  · exact Batch53.excludes_1069 hp E
  · exact Batch53.excludes_1072 hp E
  · exact Batch53.excludes_1076 hp E
private def fresh54 : List ℕ := [1082, 1084, 1087, 1091, 1093, 1094, 1096, 1097]
private theorem ok54 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : ∀d∈fresh54,m%(2*d)≠d := by
  intro d h
  simp only [fresh54,List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact Batch54.excludes_1082 hp E
  · exact Batch54.excludes_1084 hp E
  · exact Batch54.excludes_1087 hp E
  · exact Batch54.excludes_1091 hp E
  · exact Batch54.excludes_1093 hp E
  · exact Batch54.excludes_1094 hp E
  · exact Batch54.excludes_1096 hp E
  · exact Batch54.excludes_1097 hp E
private def fresh55 : List ℕ := [1103, 1108, 1109, 1112, 1114, 1117]
private theorem ok55 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : ∀d∈fresh55,m%(2*d)≠d := by
  intro d h
  simp only [fresh55,List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with rfl|rfl|rfl|rfl|rfl|rfl
  · exact Batch55.excludes_1103 hp E
  · exact Batch55.excludes_1108 hp E
  · exact Batch55.excludes_1109 hp E
  · exact Batch55.excludes_1112 hp E
  · exact Batch55.excludes_1114 hp E
  · exact Batch55.excludes_1117 hp E
private def fresh56 : List ℕ := [1123, 1124, 1126, 1129, 1132, 1136, 1138]
private theorem ok56 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : ∀d∈fresh56,m%(2*d)≠d := by
  intro d h
  simp only [fresh56,List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact Batch56.excludes_1123 hp E
  · exact Batch56.excludes_1124 hp E
  · exact Batch56.excludes_1126 hp E
  · exact Batch56.excludes_1129 hp E
  · exact Batch56.excludes_1132 hp E
  · exact Batch56.excludes_1136 hp E
  · exact Batch56.excludes_1138 hp E
private def fresh57 : List ℕ := [1142, 1151, 1153, 1154]
private theorem ok57 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : ∀d∈fresh57,m%(2*d)≠d := by
  intro d h
  simp only [fresh57,List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with rfl|rfl|rfl|rfl
  · exact Batch57.excludes_1142 hp E
  · exact Batch57.excludes_1151 hp E
  · exact Batch57.excludes_1153 hp E
  · exact Batch57.excludes_1154 hp E
private def fresh58 : List ℕ := [1163, 1168, 1171, 1172, 1174]
private theorem ok58 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : ∀d∈fresh58,m%(2*d)≠d := by
  intro d h
  simp only [fresh58,List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with rfl|rfl|rfl|rfl|rfl
  · exact Batch58.excludes_1163 hp E
  · exact Batch58.excludes_1168 hp E
  · exact Batch58.excludes_1171 hp E
  · exact Batch58.excludes_1172 hp E
  · exact Batch58.excludes_1174 hp E
private def fresh59 : List ℕ := [1181, 1186, 1187, 1192, 1193, 1198]
private theorem ok59 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : ∀d∈fresh59,m%(2*d)≠d := by
  intro d h
  simp only [fresh59,List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with rfl|rfl|rfl|rfl|rfl|rfl
  · exact Batch59.excludes_1181 hp E
  · exact Batch59.excludes_1186 hp E
  · exact Batch59.excludes_1187 hp E
  · exact Batch59.excludes_1192 hp E
  · exact Batch59.excludes_1193 hp E
  · exact Batch59.excludes_1198 hp E
private def fresh60 : List ℕ := [1201, 1202, 1208, 1213, 1214, 1217]
private theorem ok60 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : ∀d∈fresh60,m%(2*d)≠d := by
  intro d h
  simp only [fresh60,List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with rfl|rfl|rfl|rfl|rfl|rfl
  · exact Batch60.excludes_1201 hp E
  · exact Batch60.excludes_1202 hp E
  · exact Batch60.excludes_1208 hp E
  · exact Batch60.excludes_1213 hp E
  · exact Batch60.excludes_1214 hp E
  · exact Batch60.excludes_1217 hp E
private def fresh61 : List ℕ := [1223, 1226, 1228, 1229, 1231, 1234, 1237, 1238]
private theorem ok61 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : ∀d∈fresh61,m%(2*d)≠d := by
  intro d h
  simp only [fresh61,List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact Batch61.excludes_1223 hp E
  · exact Batch61.excludes_1226 hp E
  · exact Batch61.excludes_1228 hp E
  · exact Batch61.excludes_1229 hp E
  · exact Batch61.excludes_1231 hp E
  · exact Batch61.excludes_1234 hp E
  · exact Batch61.excludes_1237 hp E
  · exact Batch61.excludes_1238 hp E
private def fresh62 : List ℕ := [1244, 1249, 1252, 1256]
private theorem ok62 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : ∀d∈fresh62,m%(2*d)≠d := by
  intro d h
  simp only [fresh62,List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with rfl|rfl|rfl|rfl
  · exact Batch62.excludes_1244 hp E
  · exact Batch62.excludes_1249 hp E
  · exact Batch62.excludes_1252 hp E
  · exact Batch62.excludes_1256 hp E
private def fresh63 : List ℕ := [1262, 1264, 1277, 1279]
private theorem ok63 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : ∀d∈fresh63,m%(2*d)≠d := by
  intro d h
  simp only [fresh63,List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with rfl|rfl|rfl|rfl
  · exact Batch63.excludes_1262 hp E
  · exact Batch63.excludes_1264 hp E
  · exact Batch63.excludes_1277 hp E
  · exact Batch63.excludes_1279 hp E
private def fresh64 : List ℕ := [1282, 1283, 1286, 1289, 1291, 1294, 1297]
private theorem ok64 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : ∀d∈fresh64,m%(2*d)≠d := by
  intro d h
  simp only [fresh64,List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact Batch64.excludes_1282 hp E
  · exact Batch64.excludes_1283 hp E
  · exact Batch64.excludes_1286 hp E
  · exact Batch64.excludes_1289 hp E
  · exact Batch64.excludes_1291 hp E
  · exact Batch64.excludes_1294 hp E
  · exact Batch64.excludes_1297 hp E
private def fresh65 : List ℕ := [1301, 1303, 1304, 1306, 1307, 1318, 1319]
private theorem ok65 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : ∀d∈fresh65,m%(2*d)≠d := by
  intro d h
  simp only [fresh65,List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact Batch65.excludes_1301 hp E
  · exact Batch65.excludes_1303 hp E
  · exact Batch65.excludes_1304 hp E
  · exact Batch65.excludes_1306 hp E
  · exact Batch65.excludes_1307 hp E
  · exact Batch65.excludes_1318 hp E
  · exact Batch65.excludes_1319 hp E
private def fresh66 : List ℕ := [1321, 1322, 1324, 1327, 1328, 1336]
private theorem ok66 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : ∀d∈fresh66,m%(2*d)≠d := by
  intro d h
  simp only [fresh66,List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with rfl|rfl|rfl|rfl|rfl|rfl
  · exact Batch66.excludes_1321 hp E
  · exact Batch66.excludes_1322 hp E
  · exact Batch66.excludes_1324 hp E
  · exact Batch66.excludes_1327 hp E
  · exact Batch66.excludes_1328 hp E
  · exact Batch66.excludes_1336 hp E
private def fresh67 : List ℕ := [1346, 1348, 1354]
private theorem ok67 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : ∀d∈fresh67,m%(2*d)≠d := by
  intro d h
  simp only [fresh67,List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with rfl|rfl|rfl
  · exact Batch67.excludes_1346 hp E
  · exact Batch67.excludes_1348 hp E
  · exact Batch67.excludes_1354 hp E
private def fresh68 : List ℕ := [1361, 1366, 1367, 1373]
private theorem ok68 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : ∀d∈fresh68,m%(2*d)≠d := by
  intro d h
  simp only [fresh68,List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with rfl|rfl|rfl|rfl
  · exact Batch68.excludes_1361 hp E
  · exact Batch68.excludes_1366 hp E
  · exact Batch68.excludes_1367 hp E
  · exact Batch68.excludes_1373 hp E
private def fresh69 : List ℕ := [1381, 1382, 1384, 1388, 1396, 1399]
private theorem ok69 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : ∀d∈fresh69,m%(2*d)≠d := by
  intro d h
  simp only [fresh69,List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with rfl|rfl|rfl|rfl|rfl|rfl
  · exact Batch69.excludes_1381 hp E
  · exact Batch69.excludes_1382 hp E
  · exact Batch69.excludes_1384 hp E
  · exact Batch69.excludes_1388 hp E
  · exact Batch69.excludes_1396 hp E
  · exact Batch69.excludes_1399 hp E
private def fresh70 : List ℕ := [1402, 1409, 1418]
private theorem ok70 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : ∀d∈fresh70,m%(2*d)≠d := by
  intro d h
  simp only [fresh70,List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with rfl|rfl|rfl
  · exact Batch70.excludes_1402 hp E
  · exact Batch70.excludes_1409 hp E
  · exact Batch70.excludes_1418 hp E
private def fresh71 : List ℕ := [1423, 1424, 1427, 1429, 1432, 1436, 1438, 1439]
private theorem ok71 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : ∀d∈fresh71,m%(2*d)≠d := by
  intro d h
  simp only [fresh71,List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact Batch71.excludes_1423 hp E
  · exact Batch71.excludes_1424 hp E
  · exact Batch71.excludes_1427 hp E
  · exact Batch71.excludes_1429 hp E
  · exact Batch71.excludes_1432 hp E
  · exact Batch71.excludes_1436 hp E
  · exact Batch71.excludes_1438 hp E
  · exact Batch71.excludes_1439 hp E
private def fresh72 : List ℕ := [1447, 1448, 1451, 1453, 1454, 1459]
private theorem ok72 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : ∀d∈fresh72,m%(2*d)≠d := by
  intro d h
  simp only [fresh72,List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with rfl|rfl|rfl|rfl|rfl|rfl
  · exact Batch72.excludes_1447 hp E
  · exact Batch72.excludes_1448 hp E
  · exact Batch72.excludes_1451 hp E
  · exact Batch72.excludes_1453 hp E
  · exact Batch72.excludes_1454 hp E
  · exact Batch72.excludes_1459 hp E
private def fresh73 : List ℕ := [1466, 1468, 1471, 1478]
private theorem ok73 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : ∀d∈fresh73,m%(2*d)≠d := by
  intro d h
  simp only [fresh73,List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with rfl|rfl|rfl|rfl
  · exact Batch73.excludes_1466 hp E
  · exact Batch73.excludes_1468 hp E
  · exact Batch73.excludes_1471 hp E
  · exact Batch73.excludes_1478 hp E
private def fresh74 : List ℕ := [1481, 1483, 1486, 1487, 1489, 1492, 1493, 1499]
private theorem ok74 {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : ∀d∈fresh74,m%(2*d)≠d := by
  intro d h
  simp only [fresh74,List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact Batch74.excludes_1481 hp E
  · exact Batch74.excludes_1483 hp E
  · exact Batch74.excludes_1486 hp E
  · exact Batch74.excludes_1487 hp E
  · exact Batch74.excludes_1489 hp E
  · exact Batch74.excludes_1492 hp E
  · exact Batch74.excludes_1493 hp E
  · exact Batch74.excludes_1499 hp E
private def fresh : List ℕ := fresh10 ++ (fresh11 ++ (fresh12 ++ (fresh13 ++ (fresh14 ++ (fresh15 ++ (fresh16 ++ (fresh17 ++ (fresh18 ++ (fresh19 ++ (fresh20 ++ (fresh21 ++ (fresh22 ++ (fresh23 ++ (fresh24 ++ (fresh25 ++ (fresh26 ++ (fresh27 ++ (fresh28 ++ (fresh29 ++ (fresh30 ++ (fresh31 ++ (fresh32 ++ (fresh33 ++ (fresh34 ++ (fresh35 ++ (fresh36 ++ (fresh37 ++ (fresh38 ++ (fresh39 ++ (fresh40 ++ (fresh41 ++ (fresh42 ++ (fresh43 ++ (fresh44 ++ (fresh45 ++ (fresh46 ++ (fresh47 ++ (fresh48 ++ (fresh49 ++ (fresh50 ++ (fresh51 ++ (fresh52 ++ (fresh53 ++ (fresh54 ++ (fresh55 ++ (fresh56 ++ (fresh57 ++ (fresh58 ++ (fresh59 ++ (fresh60 ++ (fresh61 ++ (fresh62 ++ (fresh63 ++ (fresh64 ++ (fresh65 ++ (fresh66 ++ (fresh67 ++ (fresh68 ++ (fresh69 ++ (fresh70 ++ (fresh71 ++ (fresh72 ++ (fresh73 ++ (fresh74))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
private theorem fresh_ok {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) : ∀d∈fresh,m%(2*d)≠d :=
  appendValid (xs:=fresh10) (ok10 hp E) (appendValid (xs:=fresh11) (ok11 hp E) (appendValid (xs:=fresh12) (ok12 hp E) (appendValid (xs:=fresh13) (ok13 hp E) (appendValid (xs:=fresh14) (ok14 hp E) (appendValid (xs:=fresh15) (ok15 hp E) (appendValid (xs:=fresh16) (ok16 hp E) (appendValid (xs:=fresh17) (ok17 hp E) (appendValid (xs:=fresh18) (ok18 hp E) (appendValid (xs:=fresh19) (ok19 hp E) (appendValid (xs:=fresh20) (ok20 hp E) (appendValid (xs:=fresh21) (ok21 hp E) (appendValid (xs:=fresh22) (ok22 hp E) (appendValid (xs:=fresh23) (ok23 hp E) (appendValid (xs:=fresh24) (ok24 hp E) (appendValid (xs:=fresh25) (ok25 hp E) (appendValid (xs:=fresh26) (ok26 hp E) (appendValid (xs:=fresh27) (ok27 hp E) (appendValid (xs:=fresh28) (ok28 hp E) (appendValid (xs:=fresh29) (ok29 hp E) (appendValid (xs:=fresh30) (ok30 hp E) (appendValid (xs:=fresh31) (ok31 hp E) (appendValid (xs:=fresh32) (ok32 hp E) (appendValid (xs:=fresh33) (ok33 hp E) (appendValid (xs:=fresh34) (ok34 hp E) (appendValid (xs:=fresh35) (ok35 hp E) (appendValid (xs:=fresh36) (ok36 hp E) (appendValid (xs:=fresh37) (ok37 hp E) (appendValid (xs:=fresh38) (ok38 hp E) (appendValid (xs:=fresh39) (ok39 hp E) (appendValid (xs:=fresh40) (ok40 hp E) (appendValid (xs:=fresh41) (ok41 hp E) (appendValid (xs:=fresh42) (ok42 hp E) (appendValid (xs:=fresh43) (ok43 hp E) (appendValid (xs:=fresh44) (ok44 hp E) (appendValid (xs:=fresh45) (ok45 hp E) (appendValid (xs:=fresh46) (ok46 hp E) (appendValid (xs:=fresh47) (ok47 hp E) (appendValid (xs:=fresh48) (ok48 hp E) (appendValid (xs:=fresh49) (ok49 hp E) (appendValid (xs:=fresh50) (ok50 hp E) (appendValid (xs:=fresh51) (ok51 hp E) (appendValid (xs:=fresh52) (ok52 hp E) (appendValid (xs:=fresh53) (ok53 hp E) (appendValid (xs:=fresh54) (ok54 hp E) (appendValid (xs:=fresh55) (ok55 hp E) (appendValid (xs:=fresh56) (ok56 hp E) (appendValid (xs:=fresh57) (ok57 hp E) (appendValid (xs:=fresh58) (ok58 hp E) (appendValid (xs:=fresh59) (ok59 hp E) (appendValid (xs:=fresh60) (ok60 hp E) (appendValid (xs:=fresh61) (ok61 hp E) (appendValid (xs:=fresh62) (ok62 hp E) (appendValid (xs:=fresh63) (ok63 hp E) (appendValid (xs:=fresh64) (ok64 hp E) (appendValid (xs:=fresh65) (ok65 hp E) (appendValid (xs:=fresh66) (ok66 hp E) (appendValid (xs:=fresh67) (ok67 hp E) (appendValid (xs:=fresh68) (ok68 hp E) (appendValid (xs:=fresh69) (ok69 hp E) (appendValid (xs:=fresh70) (ok70 hp E) (appendValid (xs:=fresh71) (ok71 hp E) (appendValid (xs:=fresh72) (ok72 hp E) (appendValid (xs:=fresh73) (ok73 hp E) (ok74 hp E))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
private def periods : List ℕ := residues0 ++ (residues1 ++ ([158, 169] ++ fresh))
private theorem valid_periods {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) :
    ∀ d ∈ periods, m % (2*d) ≠ d := by
  have hr : ∀ d ∈ ([158, 169] : List ℕ), m % (2*d) ≠ d := by
    intro d hd
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hd
    rcases hd with rfl | rfl
    · exact Rare.ban_a_158 hp E
    · exact Rare.ban_a_169 hp E
  exact appendValid (old_0_ok hp E) (appendValid (old_1_ok hp E) (appendValid hr (fresh_ok hp E)))
def survivingBinary : List ℕ := [808,1259,1268,1412,1433]
private def covered (m : ℕ) := (decide (m≤200) || survivingBinary.contains m) || periods.any (fun d => m%(2*d)==d)
private theorem sweep : (List.range 1501).all covered := by decide +kernel
theorem interval_1500_balance {m e : ℕ} {P : Finset ℕ} (hp : ∀p∈P,p.Prime ∧ p≠2)
    (E : (2^m+1)*(1+3^e)*∏p∈P,(p+1)=2^(m+1)*3^e*∏p∈P,p) (hm : 200 < m) (hmax : m≤1500) : m ∈ survivingBinary := by
  have h := List.all_eq_true.mp sweep m (List.mem_range.mpr (Nat.lt_succ_of_le hmax))
  simp only [covered,Bool.or_eq_true,decide_eq_true_eq,List.any_eq_true,beq_iff_eq,List.contains_iff_mem] at h
  rcases h with (hl|hs)|⟨d,hd,hres⟩
  · exact (Nat.not_le_of_gt hm hl).elim
  · exact hs
  · exfalso
    exact valid_periods hp E d hd hres

theorem finite_binary_classification {n : ℕ} (h : Erdos1052.IsUnitaryPerfect n)
    (hiff : ∀p,p.Prime ∧ p≠2 ∧ p^2∣n ↔ p=3) : n=90 ∨ (35∣n ∧ (1500 < n.factorization 2 ∨ n.factorization 2 ∈ survivingBinary)) := by
  obtain h90|⟨h35,h201⟩ := ninety_or_thirty_five_and_two_pow h hiff
  · exact Or.inl h90
  right
  refine ⟨h35,?_⟩
  have hm : 201≤n.factorization 2 := (Nat.prime_two.pow_dvd_iff_le_factorization (k:=201) h.2.ne').mp h201
  obtain ⟨P,hP,E⟩ := only_three_balance h hiff
  by_cases hi : 1500 < n.factorization 2
  · exact Or.inl hi
  exact Or.inr (interval_1500_balance hP E hm (Nat.le_of_not_gt hi))
#print axioms finite_binary_classification
end Erdos1052.BinarySieve
