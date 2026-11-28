import Temp1052Support5Data
namespace Erdos1052.Support5
set_option maxRecDepth 12000
set_option maxHeartbeats 2000000
private def blk (i : ℕ) : Bool := (List.range 16).all fun j =>
  let p := i*16+j
  decide (1000<p) || good.contains p || invalid p
private theorem blk0 : blk 0 := by decide +kernel
private theorem blk1 : blk 1 := by decide +kernel
private theorem blk2 : blk 2 := by decide +kernel
private theorem blk3 : blk 3 := by decide +kernel
private theorem blk4 : blk 4 := by decide +kernel
private theorem blk5 : blk 5 := by decide +kernel
private theorem blk6 : blk 6 := by decide +kernel
private theorem blk7 : blk 7 := by decide +kernel
private theorem blk8 : blk 8 := by decide +kernel
private theorem blk9 : blk 9 := by decide +kernel
private theorem blk10 : blk 10 := by decide +kernel
private theorem blk11 : blk 11 := by decide +kernel
private theorem blk12 : blk 12 := by decide +kernel
private theorem blk13 : blk 13 := by decide +kernel
private theorem blk14 : blk 14 := by decide +kernel
private theorem blk15 : blk 15 := by decide +kernel
private theorem blk16 : blk 16 := by decide +kernel
private theorem blk17 : blk 17 := by decide +kernel
private theorem blk18 : blk 18 := by decide +kernel
private theorem blk19 : blk 19 := by decide +kernel
private theorem blk20 : blk 20 := by decide +kernel
private theorem blk21 : blk 21 := by decide +kernel
private theorem blk22 : blk 22 := by decide +kernel
private theorem blk23 : blk 23 := by decide +kernel
private theorem blk24 : blk 24 := by decide +kernel
private theorem blk25 : blk 25 := by decide +kernel
private theorem blk26 : blk 26 := by decide +kernel
private theorem blk27 : blk 27 := by decide +kernel
private theorem blk28 : blk 28 := by decide +kernel
private theorem blk29 : blk 29 := by decide +kernel
private theorem blk30 : blk 30 := by decide +kernel
private theorem blk31 : blk 31 := by decide +kernel
private theorem blk32 : blk 32 := by decide +kernel
private theorem blk33 : blk 33 := by decide +kernel
private theorem blk34 : blk 34 := by decide +kernel
private theorem blk35 : blk 35 := by decide +kernel
private theorem blk36 : blk 36 := by decide +kernel
private theorem blk37 : blk 37 := by decide +kernel
private theorem blk38 : blk 38 := by decide +kernel
private theorem blk39 : blk 39 := by decide +kernel
private theorem blk40 : blk 40 := by decide +kernel
private theorem blk41 : blk 41 := by decide +kernel
private theorem blk42 : blk 42 := by decide +kernel
private theorem blk43 : blk 43 := by decide +kernel
private theorem blk44 : blk 44 := by decide +kernel
private theorem blk45 : blk 45 := by decide +kernel
private theorem blk46 : blk 46 := by decide +kernel
private theorem blk47 : blk 47 := by decide +kernel
private theorem blk48 : blk 48 := by decide +kernel
private theorem blk49 : blk 49 := by decide +kernel
private theorem blk50 : blk 50 := by decide +kernel
private theorem blk51 : blk 51 := by decide +kernel
private theorem blk52 : blk 52 := by decide +kernel
private theorem blk53 : blk 53 := by decide +kernel
private theorem blk54 : blk 54 := by decide +kernel
private theorem blk55 : blk 55 := by decide +kernel
private theorem blk56 : blk 56 := by decide +kernel
private theorem blk57 : blk 57 := by decide +kernel
private theorem blk58 : blk 58 := by decide +kernel
private theorem blk59 : blk 59 := by decide +kernel
private theorem blk60 : blk 60 := by decide +kernel
private theorem blk61 : blk 61 := by decide +kernel
private theorem blk62 : blk 62 := by decide +kernel
theorem cover : (List.range 1001).all (fun p => good.contains p || invalid p) := by
  have hall (i : Fin 63) : blk i := by
    fin_cases i
    · exact blk0
    · exact blk1
    · exact blk2
    · exact blk3
    · exact blk4
    · exact blk5
    · exact blk6
    · exact blk7
    · exact blk8
    · exact blk9
    · exact blk10
    · exact blk11
    · exact blk12
    · exact blk13
    · exact blk14
    · exact blk15
    · exact blk16
    · exact blk17
    · exact blk18
    · exact blk19
    · exact blk20
    · exact blk21
    · exact blk22
    · exact blk23
    · exact blk24
    · exact blk25
    · exact blk26
    · exact blk27
    · exact blk28
    · exact blk29
    · exact blk30
    · exact blk31
    · exact blk32
    · exact blk33
    · exact blk34
    · exact blk35
    · exact blk36
    · exact blk37
    · exact blk38
    · exact blk39
    · exact blk40
    · exact blk41
    · exact blk42
    · exact blk43
    · exact blk44
    · exact blk45
    · exact blk46
    · exact blk47
    · exact blk48
    · exact blk49
    · exact blk50
    · exact blk51
    · exact blk52
    · exact blk53
    · exact blk54
    · exact blk55
    · exact blk56
    · exact blk57
    · exact blk58
    · exact blk59
    · exact blk60
    · exact blk61
    · exact blk62
  apply List.all_eq_true.mpr
  intro p hp
  have hp' := List.mem_range.mp hp
  have h := List.all_eq_true.mp (hall ⟨p/16,by omega⟩) (p%16) (List.mem_range.mpr (Nat.mod_lt _ (by decide)))
  change ((decide (1000 < p/16*16+p%16) || good.contains (p/16*16+p%16)) || invalid (p/16*16+p%16))=true at h
  rw [show p/16*16+p%16=p by omega] at h
  simpa [show ¬ 1000 < p by omega] using h
#print axioms cover
end Erdos1052.Support5
