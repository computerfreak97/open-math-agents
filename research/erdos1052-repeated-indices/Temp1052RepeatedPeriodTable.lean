import Temp1052FourPowerCaps
import Temp1052PriorPeriodAccess
import Temp1052RepeatedBatch00
import Temp1052RepeatedBatch01
import Temp1052RepeatedBatch02
import Temp1052RepeatedBatch03
import Temp1052RepeatedBatch04
import Temp1052RepeatedBatch05
import Temp1052RepeatedBatch06
import Temp1052RepeatedBatch07
import Temp1052RepeatedBatch08
import Temp1052RepeatedBatch09
import Temp1052RepeatedBatch10
import Temp1052RepeatedBatch11
import Temp1052RepeatedFinal00
import Temp1052RepeatedFinal01
import Temp1052RepeatedFinal02
import Temp1052RepeatedSmall00
/-! Higher-index Pocklington roots and the checked prior 801–1200 table
exhaust the four maximal-multiplicity rows. -/
namespace Erdos1052.RepeatedRoots
open ConcreteForest ConcreteForest.TernaryBlocks
open Erdos1052.ExponentRange1200
set_option maxRecDepth 60000
set_option maxHeartbeats 6000000

def periods0 : List (ℕ×ℕ):=[(877,10),(953,11),(983,2),(1063,6),(1097,9),(1153,3),(1201,9),(1213,16),(1217,6),(1223,4),(1229,2),(1231,7)]
theorem periods0_ok {n:ℕ} (hp:IsUnitaryPerfect n) (only:∀t:ℕ,t.Prime ∧ t≠2 ∧ t^2∣n ↔ t=3) (oe:Odd (n.factorization 3)) (z:ℕ×ℕ) (mem:z∈periods0): ¬z.1^z.2∣n.factorization 3 := by
  simp only [periods0,List.mem_cons,List.not_mem_nil,or_false] at mem
  rcases mem with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact Temp1052RepeatedBatch00.exclude_877_10 hp only oe
  · exact Temp1052RepeatedBatch00.exclude_953_11 hp only oe
  · exact Temp1052RepeatedBatch00.exclude_983_2 hp only oe
  · exact Temp1052RepeatedBatch00.exclude_1063_6 hp only oe
  · exact Temp1052RepeatedBatch00.exclude_1097_9 hp only oe
  · exact Temp1052RepeatedBatch00.exclude_1153_3 hp only oe
  · exact Temp1052RepeatedBatch01.exclude_1201_9 hp only oe
  · exact Temp1052RepeatedBatch01.exclude_1213_16 hp only oe
  · exact Temp1052RepeatedBatch01.exclude_1217_6 hp only oe
  · exact Temp1052RepeatedFinal00.exclude_1223_4 hp only oe
  · exact Temp1052RepeatedBatch01.exclude_1229_2 hp only oe
  · exact Temp1052RepeatedBatch01.exclude_1231_7 hp only oe

def periods1 : List (ℕ×ℕ):=[(1237,4),(1249,2),(1259,1),(1277,1),(1279,4),(1283,4),(1289,1),(1291,10),(1297,2),(1301,12),(1303,8),(1307,5)]
theorem periods1_ok {n:ℕ} (hp:IsUnitaryPerfect n) (only:∀t:ℕ,t.Prime ∧ t≠2 ∧ t^2∣n ↔ t=3) (oe:Odd (n.factorization 3)) (z:ℕ×ℕ) (mem:z∈periods1): ¬z.1^z.2∣n.factorization 3 := by
  simp only [periods1,List.mem_cons,List.not_mem_nil,or_false] at mem
  rcases mem with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact Temp1052RepeatedBatch01.exclude_1237_4 hp only oe
  · exact Temp1052RepeatedBatch02.exclude_1249_2 hp only oe
  · exact Temp1052RepeatedFinal00.exclude_1259_1 hp only oe
  · exact Temp1052RepeatedFinal00.exclude_1277_1 hp only oe
  · exact Temp1052RepeatedBatch02.exclude_1279_4 hp only oe
  · exact Temp1052RepeatedBatch02.exclude_1283_4 hp only oe
  · exact Temp1052RepeatedSmall00.exclude_1289_1 hp only oe
  · exact Temp1052RepeatedBatch02.exclude_1291_10 hp only oe
  · exact Temp1052RepeatedBatch02.exclude_1297_2 hp only oe
  · exact Temp1052RepeatedBatch03.exclude_1301_12 hp only oe
  · exact Temp1052RepeatedBatch03.exclude_1303_8 hp only oe
  · exact Temp1052RepeatedBatch03.exclude_1307_5 hp only oe

def periods2 : List (ℕ×ℕ):=[(1319,3),(1321,5),(1327,2),(1361,13),(1367,4),(1373,1),(1381,15),(1399,3),(1409,4),(1423,2),(1427,4),(1429,1)]
theorem periods2_ok {n:ℕ} (hp:IsUnitaryPerfect n) (only:∀t:ℕ,t.Prime ∧ t≠2 ∧ t^2∣n ↔ t=3) (oe:Odd (n.factorization 3)) (z:ℕ×ℕ) (mem:z∈periods2): ¬z.1^z.2∣n.factorization 3 := by
  simp only [periods2,List.mem_cons,List.not_mem_nil,or_false] at mem
  rcases mem with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact Temp1052RepeatedBatch03.exclude_1319_3 hp only oe
  · exact Temp1052RepeatedBatch03.exclude_1321_5 hp only oe
  · exact Temp1052RepeatedBatch03.exclude_1327_2 hp only oe
  · exact Temp1052RepeatedBatch04.exclude_1361_13 hp only oe
  · exact Temp1052RepeatedBatch04.exclude_1367_4 hp only oe
  · exact Temp1052RepeatedFinal00.exclude_1373_1 hp only oe
  · exact Temp1052RepeatedBatch04.exclude_1381_15 hp only oe
  · exact Temp1052RepeatedBatch04.exclude_1399_3 hp only oe
  · exact Temp1052RepeatedBatch04.exclude_1409_4 hp only oe
  · exact Temp1052RepeatedBatch05.exclude_1423_2 hp only oe
  · exact Temp1052RepeatedBatch05.exclude_1427_4 hp only oe
  · exact Temp1052RepeatedFinal00.exclude_1429_1 hp only oe

def periods3 : List (ℕ×ℕ):=[(1433,2),(1439,2),(1447,10),(1451,6),(1453,3),(1459,9),(1471,1),(1481,10),(1483,6),(1487,2),(1489,2),(1493,3)]
theorem periods3_ok {n:ℕ} (hp:IsUnitaryPerfect n) (only:∀t:ℕ,t.Prime ∧ t≠2 ∧ t^2∣n ↔ t=3) (oe:Odd (n.factorization 3)) (z:ℕ×ℕ) (mem:z∈periods3): ¬z.1^z.2∣n.factorization 3 := by
  simp only [periods3,List.mem_cons,List.not_mem_nil,or_false] at mem
  rcases mem with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact Temp1052RepeatedBatch05.exclude_1433_2 hp only oe
  · exact Temp1052RepeatedBatch05.exclude_1439_2 hp only oe
  · exact Temp1052RepeatedBatch05.exclude_1447_10 hp only oe
  · exact Temp1052RepeatedBatch06.exclude_1451_6 hp only oe
  · exact Temp1052RepeatedBatch06.exclude_1453_3 hp only oe
  · exact Temp1052RepeatedBatch06.exclude_1459_9 hp only oe
  · exact Temp1052RepeatedFinal00.exclude_1471_1 hp only oe
  · exact Temp1052RepeatedBatch06.exclude_1481_10 hp only oe
  · exact Temp1052RepeatedBatch06.exclude_1483_6 hp only oe
  · exact Temp1052RepeatedBatch06.exclude_1487_2 hp only oe
  · exact Temp1052RepeatedBatch07.exclude_1489_2 hp only oe
  · exact Temp1052RepeatedBatch07.exclude_1493_3 hp only oe

def periods4 : List (ℕ×ℕ):=[(1499,4),(1511,6),(1523,3),(1531,1),(1543,1),(1549,4),(1553,8),(1559,13),(1567,1),(1571,5),(1579,11),(1583,1)]
theorem periods4_ok {n:ℕ} (hp:IsUnitaryPerfect n) (only:∀t:ℕ,t.Prime ∧ t≠2 ∧ t^2∣n ↔ t=3) (oe:Odd (n.factorization 3)) (z:ℕ×ℕ) (mem:z∈periods4): ¬z.1^z.2∣n.factorization 3 := by
  simp only [periods4,List.mem_cons,List.not_mem_nil,or_false] at mem
  rcases mem with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact Temp1052RepeatedBatch07.exclude_1499_4 hp only oe
  · exact Temp1052RepeatedBatch07.exclude_1511_6 hp only oe
  · exact Temp1052RepeatedBatch07.exclude_1523_3 hp only oe
  · exact Temp1052RepeatedFinal01.exclude_1531_1 hp only oe
  · exact Temp1052RepeatedFinal01.exclude_1543_1 hp only oe
  · exact Temp1052RepeatedBatch07.exclude_1549_4 hp only oe
  · exact Temp1052RepeatedBatch08.exclude_1553_8 hp only oe
  · exact Temp1052RepeatedBatch08.exclude_1559_13 hp only oe
  · exact Temp1052RepeatedFinal01.exclude_1567_1 hp only oe
  · exact Temp1052RepeatedBatch08.exclude_1571_5 hp only oe
  · exact Temp1052RepeatedBatch08.exclude_1579_11 hp only oe
  · exact Temp1052RepeatedFinal01.exclude_1583_1 hp only oe

def periods5 : List (ℕ×ℕ):=[(1597,3),(1601,3),(1607,4),(1609,1),(1613,1),(1619,7),(1621,2),(1627,2),(1637,10),(1657,5),(1663,4),(1667,10)]
theorem periods5_ok {n:ℕ} (hp:IsUnitaryPerfect n) (only:∀t:ℕ,t.Prime ∧ t≠2 ∧ t^2∣n ↔ t=3) (oe:Odd (n.factorization 3)) (z:ℕ×ℕ) (mem:z∈periods5): ¬z.1^z.2∣n.factorization 3 := by
  simp only [periods5,List.mem_cons,List.not_mem_nil,or_false] at mem
  rcases mem with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact Temp1052RepeatedBatch08.exclude_1597_3 hp only oe
  · exact Temp1052RepeatedBatch08.exclude_1601_3 hp only oe
  · exact Temp1052RepeatedBatch09.exclude_1607_4 hp only oe
  · exact Temp1052RepeatedFinal01.exclude_1609_1 hp only oe
  · exact Temp1052RepeatedFinal01.exclude_1613_1 hp only oe
  · exact Temp1052RepeatedBatch09.exclude_1619_7 hp only oe
  · exact Temp1052RepeatedBatch09.exclude_1621_2 hp only oe
  · exact Temp1052RepeatedBatch09.exclude_1627_2 hp only oe
  · exact Temp1052RepeatedBatch09.exclude_1637_10 hp only oe
  · exact Temp1052RepeatedBatch09.exclude_1657_5 hp only oe
  · exact Temp1052RepeatedFinal02.exclude_1663_4 hp only oe
  · exact Temp1052RepeatedBatch10.exclude_1667_10 hp only oe

def periods6 : List (ℕ×ℕ):=[(1669,13),(1693,4),(1697,3),(1699,2),(1709,17),(1721,1),(1723,1),(1733,2),(1741,2),(1747,7),(1753,11)]
theorem periods6_ok {n:ℕ} (hp:IsUnitaryPerfect n) (only:∀t:ℕ,t.Prime ∧ t≠2 ∧ t^2∣n ↔ t=3) (oe:Odd (n.factorization 3)) (z:ℕ×ℕ) (mem:z∈periods6): ¬z.1^z.2∣n.factorization 3 := by
  simp only [periods6,List.mem_cons,List.not_mem_nil,or_false] at mem
  rcases mem with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact Temp1052RepeatedBatch10.exclude_1669_13 hp only oe
  · exact Temp1052RepeatedBatch10.exclude_1693_4 hp only oe
  · exact Temp1052RepeatedBatch10.exclude_1697_3 hp only oe
  · exact Temp1052RepeatedBatch10.exclude_1699_2 hp only oe
  · exact Temp1052RepeatedBatch10.exclude_1709_17 hp only oe
  · exact Temp1052RepeatedFinal02.exclude_1721_1 hp only oe
  · exact Temp1052RepeatedFinal02.exclude_1723_1 hp only oe
  · exact Temp1052RepeatedBatch11.exclude_1733_2 hp only oe
  · exact Temp1052RepeatedBatch11.exclude_1741_2 hp only oe
  · exact Temp1052RepeatedBatch11.exclude_1747_7 hp only oe
  · exact Temp1052RepeatedBatch11.exclude_1753_11 hp only oe

def periods : List (ℕ×ℕ):=periods0++periods1++periods2++periods3++periods4++periods5++periods6
theorem periods_ok {n:ℕ} (hp:IsUnitaryPerfect n) (only:∀t:ℕ,t.Prime ∧ t≠2 ∧ t^2∣n ↔ t=3) (oe:Odd (n.factorization 3)) (z:ℕ×ℕ) (mem:z∈periods): ¬z.1^z.2∣n.factorization 3 := by
  simp only [periods,List.mem_append,or_assoc] at mem
  rcases mem with h|h|h|h|h|h|h
  · exact periods0_ok hp only oe z h
  · exact periods1_ok hp only oe z h
  · exact periods2_ok hp only oe z h
  · exact periods3_ok hp only oe z h
  · exact periods4_ok hp only oe z h
  · exact periods5_ok hp only oe z h
  · exact periods6_ok hp only oe z h

def covered (p r:ℕ):Bool:=divisors.contains p || periods.any (fun z=>z.1==p && decide (z.2≤r))

#print axioms periods_ok
end Erdos1052.RepeatedRoots
