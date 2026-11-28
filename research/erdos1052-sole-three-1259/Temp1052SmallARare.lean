import OMAReductions.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1
/-! Two additional unconditional restrictions on the exponent of 2. -/
namespace Erdos1052.SmallABudget.Rare
open OMA.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1
set_option maxRecDepth 12000
set_option maxHeartbeats 3000000
theorem cert_36558773 : Nat.Prime 36558773 := by
  refine lucas_primality 36558773 (2 : ZMod 36558773) ?_ (fun q hq hd => ?_)
  · rw [show 36558773-1=36558772 by norm_num]
    reduce_mod_char
  · have mul : 36558773 - 1 = [2 ^ 2, 17 ^ 1, 43 ^ 1, 12503 ^ 1].prod := by norm_num
    rw [mul] at hd
    obtain ⟨x,hx,hqx⟩ := (Prime.dvd_prod_iff hq.prime).mp hd
    simp only [List.mem_cons,List.mem_nil_iff,or_false] at hx
    rcases hx with rfl | rfl | rfl | rfl
    · have same := (Nat.prime_dvd_prime_iff_eq hq (by norm_num)).mp (hq.dvd_of_dvd_pow hqx)
      subst same
      rw [show (36558773-1)/2=18279386 by norm_num]
      have val : (2 : ZMod 36558773) ^ 18279386 = ((36558772 : ℕ) : ZMod 36558773) := by
        push_cast
        reduce_mod_char
      rw [val]
      exact zmod_ne_one (by norm_num)
    · have same := (Nat.prime_dvd_prime_iff_eq hq (by norm_num)).mp (hq.dvd_of_dvd_pow hqx)
      subst same
      rw [show (36558773-1)/17=2150516 by norm_num]
      have val : (2 : ZMod 36558773) ^ 2150516 = ((507883 : ℕ) : ZMod 36558773) := by
        push_cast
        reduce_mod_char
      rw [val]
      exact zmod_ne_one (by norm_num)
    · have same := (Nat.prime_dvd_prime_iff_eq hq (by norm_num)).mp (hq.dvd_of_dvd_pow hqx)
      subst same
      rw [show (36558773-1)/43=850204 by norm_num]
      have val : (2 : ZMod 36558773) ^ 850204 = ((25984793 : ℕ) : ZMod 36558773) := by
        push_cast
        reduce_mod_char
      rw [val]
      exact zmod_ne_one (by norm_num)
    · have same := (Nat.prime_dvd_prime_iff_eq hq (by norm_num)).mp (hq.dvd_of_dvd_pow hqx)
      subst same
      rw [show (36558773-1)/12503=2924 by norm_num]
      have val : (2 : ZMod 36558773) ^ 2924 = ((17015753 : ℕ) : ZMod 36558773) := by
        push_cast
        reduce_mod_char
      rw [val]
      exact zmod_ne_one (by norm_num)
theorem cert_916978591 : Nat.Prime 916978591 := by
  refine lucas_primality 916978591 (11 : ZMod 916978591) ?_ (fun q hq hd => ?_)
  · rw [show 916978591-1=916978590 by norm_num]
    reduce_mod_char
  · have mul : 916978591 - 1 = [2 ^ 1, 3 ^ 3, 5 ^ 1, 11 ^ 1, 59 ^ 1, 5233 ^ 1].prod := by norm_num
    rw [mul] at hd
    obtain ⟨x,hx,hqx⟩ := (Prime.dvd_prod_iff hq.prime).mp hd
    simp only [List.mem_cons,List.mem_nil_iff,or_false] at hx
    rcases hx with rfl | rfl | rfl | rfl | rfl | rfl
    · have same := (Nat.prime_dvd_prime_iff_eq hq (by norm_num)).mp (hq.dvd_of_dvd_pow hqx)
      subst same
      rw [show (916978591-1)/2=458489295 by norm_num]
      have val : (11 : ZMod 916978591) ^ 458489295 = ((916978590 : ℕ) : ZMod 916978591) := by
        push_cast
        reduce_mod_char
      rw [val]
      exact zmod_ne_one (by norm_num)
    · have same := (Nat.prime_dvd_prime_iff_eq hq (by norm_num)).mp (hq.dvd_of_dvd_pow hqx)
      subst same
      rw [show (916978591-1)/3=305659530 by norm_num]
      have val : (11 : ZMod 916978591) ^ 305659530 = ((98334407 : ℕ) : ZMod 916978591) := by
        push_cast
        reduce_mod_char
      rw [val]
      exact zmod_ne_one (by norm_num)
    · have same := (Nat.prime_dvd_prime_iff_eq hq (by norm_num)).mp (hq.dvd_of_dvd_pow hqx)
      subst same
      rw [show (916978591-1)/5=183395718 by norm_num]
      have val : (11 : ZMod 916978591) ^ 183395718 = ((250899139 : ℕ) : ZMod 916978591) := by
        push_cast
        reduce_mod_char
      rw [val]
      exact zmod_ne_one (by norm_num)
    · have same := (Nat.prime_dvd_prime_iff_eq hq (by norm_num)).mp (hq.dvd_of_dvd_pow hqx)
      subst same
      rw [show (916978591-1)/11=83361690 by norm_num]
      have val : (11 : ZMod 916978591) ^ 83361690 = ((657508089 : ℕ) : ZMod 916978591) := by
        push_cast
        reduce_mod_char
      rw [val]
      exact zmod_ne_one (by norm_num)
    · have same := (Nat.prime_dvd_prime_iff_eq hq (by norm_num)).mp (hq.dvd_of_dvd_pow hqx)
      subst same
      rw [show (916978591-1)/59=15542010 by norm_num]
      have val : (11 : ZMod 916978591) ^ 15542010 = ((237480556 : ℕ) : ZMod 916978591) := by
        push_cast
        reduce_mod_char
      rw [val]
      exact zmod_ne_one (by norm_num)
    · have same := (Nat.prime_dvd_prime_iff_eq hq (by norm_num)).mp (hq.dvd_of_dvd_pow hqx)
      subst same
      rw [show (916978591-1)/5233=175230 by norm_num]
      have val : (11 : ZMod 916978591) ^ 175230 = ((466838143 : ℕ) : ZMod 916978591) := by
        push_cast
        reduce_mod_char
      rw [val]
      exact zmod_ne_one (by norm_num)
theorem cert_381364611866507317969 : Nat.Prime 381364611866507317969 := by
  refine lucas_primality 381364611866507317969 (11 : ZMod 381364611866507317969) ?_ (fun q hq hd => ?_)
  · rw [show 381364611866507317969-1=381364611866507317968 by norm_num]
    reduce_mod_char
  · have mul : 381364611866507317969 - 1 = [2 ^ 4, 3 ^ 2, 79 ^ 1, 36558773 ^ 1, 916978591 ^ 1].prod := by norm_num
    rw [mul] at hd
    obtain ⟨x,hx,hqx⟩ := (Prime.dvd_prod_iff hq.prime).mp hd
    simp only [List.mem_cons,List.mem_nil_iff,or_false] at hx
    rcases hx with rfl | rfl | rfl | rfl | rfl
    · have same := (Nat.prime_dvd_prime_iff_eq hq (by norm_num)).mp (hq.dvd_of_dvd_pow hqx)
      subst same
      rw [show (381364611866507317969-1)/2=190682305933253658984 by norm_num]
      have val : (11 : ZMod 381364611866507317969) ^ 190682305933253658984 = ((381364611866507317968 : ℕ) : ZMod 381364611866507317969) := by
        push_cast
        reduce_mod_char
      rw [val]
      exact zmod_ne_one (by norm_num)
    · have same := (Nat.prime_dvd_prime_iff_eq hq (by norm_num)).mp (hq.dvd_of_dvd_pow hqx)
      subst same
      rw [show (381364611866507317969-1)/3=127121537288835772656 by norm_num]
      have val : (11 : ZMod 381364611866507317969) ^ 127121537288835772656 = ((61510718203085472013 : ℕ) : ZMod 381364611866507317969) := by
        push_cast
        reduce_mod_char
      rw [val]
      exact zmod_ne_one (by norm_num)
    · have same := (Nat.prime_dvd_prime_iff_eq hq (by norm_num)).mp (hq.dvd_of_dvd_pow hqx)
      subst same
      rw [show (381364611866507317969-1)/79=4827400150208953392 by norm_num]
      have val : (11 : ZMod 381364611866507317969) ^ 4827400150208953392 = ((381364611866507055825 : ℕ) : ZMod 381364611866507317969) := by
        push_cast
        reduce_mod_char
      rw [val]
      exact zmod_ne_one (by norm_num)
    · have same := (Nat.prime_dvd_prime_iff_eq hq cert_36558773).mp (hq.dvd_of_dvd_pow hqx)
      subst same
      rw [show (381364611866507317969-1)/36558773=10431548451216 by norm_num]
      have val : (11 : ZMod 381364611866507317969) ^ 10431548451216 = ((184745549576384464281 : ℕ) : ZMod 381364611866507317969) := by
        push_cast
        reduce_mod_char
      rw [val]
      exact zmod_ne_one (by norm_num)
    · have same := (Nat.prime_dvd_prime_iff_eq hq cert_916978591).mp (hq.dvd_of_dvd_pow hqx)
      subst same
      rw [show (381364611866507317969-1)/916978591=415892601648 by norm_num]
      have val : (11 : ZMod 381364611866507317969) ^ 415892601648 = ((298582275665141446601 : ℕ) : ZMod 381364611866507317969) := by
        push_cast
        reduce_mod_char
      rw [val]
      exact zmod_ne_one (by norm_num)
theorem cert_101161 : Nat.Prime 101161 := by
  refine lucas_primality 101161 (13 : ZMod 101161) ?_ (fun q hq hd => ?_)
  · rw [show 101161-1=101160 by norm_num]
    reduce_mod_char
  · have mul : 101161 - 1 = [2 ^ 3, 3 ^ 2, 5 ^ 1, 281 ^ 1].prod := by norm_num
    rw [mul] at hd
    obtain ⟨x,hx,hqx⟩ := (Prime.dvd_prod_iff hq.prime).mp hd
    simp only [List.mem_cons,List.mem_nil_iff,or_false] at hx
    rcases hx with rfl | rfl | rfl | rfl
    · have same := (Nat.prime_dvd_prime_iff_eq hq (by norm_num)).mp (hq.dvd_of_dvd_pow hqx)
      subst same
      rw [show (101161-1)/2=50580 by norm_num]
      have val : (13 : ZMod 101161) ^ 50580 = ((101160 : ℕ) : ZMod 101161) := by
        push_cast
        reduce_mod_char
      rw [val]
      exact zmod_ne_one (by norm_num)
    · have same := (Nat.prime_dvd_prime_iff_eq hq (by norm_num)).mp (hq.dvd_of_dvd_pow hqx)
      subst same
      rw [show (101161-1)/3=33720 by norm_num]
      have val : (13 : ZMod 101161) ^ 33720 = ((45308 : ℕ) : ZMod 101161) := by
        push_cast
        reduce_mod_char
      rw [val]
      exact zmod_ne_one (by norm_num)
    · have same := (Nat.prime_dvd_prime_iff_eq hq (by norm_num)).mp (hq.dvd_of_dvd_pow hqx)
      subst same
      rw [show (101161-1)/5=20232 by norm_num]
      have val : (13 : ZMod 101161) ^ 20232 = ((12739 : ℕ) : ZMod 101161) := by
        push_cast
        reduce_mod_char
      rw [val]
      exact zmod_ne_one (by norm_num)
    · have same := (Nat.prime_dvd_prime_iff_eq hq (by norm_num)).mp (hq.dvd_of_dvd_pow hqx)
      subst same
      rw [show (101161-1)/281=360 by norm_num]
      have val : (13 : ZMod 101161) ^ 360 = ((3574 : ℕ) : ZMod 101161) := by
        push_cast
        reduce_mod_char
      rw [val]
      exact zmod_ne_one (by norm_num)
theorem cert_4651012967 : Nat.Prime 4651012967 := by
  refine lucas_primality 4651012967 (5 : ZMod 4651012967) ?_ (fun q hq hd => ?_)
  · rw [show 4651012967-1=4651012966 by norm_num]
    reduce_mod_char
  · have mul : 4651012967 - 1 = [2 ^ 1, 17 ^ 1, 3943 ^ 1, 34693 ^ 1].prod := by norm_num
    rw [mul] at hd
    obtain ⟨x,hx,hqx⟩ := (Prime.dvd_prod_iff hq.prime).mp hd
    simp only [List.mem_cons,List.mem_nil_iff,or_false] at hx
    rcases hx with rfl | rfl | rfl | rfl
    · have same := (Nat.prime_dvd_prime_iff_eq hq (by norm_num)).mp (hq.dvd_of_dvd_pow hqx)
      subst same
      rw [show (4651012967-1)/2=2325506483 by norm_num]
      have val : (5 : ZMod 4651012967) ^ 2325506483 = ((4651012966 : ℕ) : ZMod 4651012967) := by
        push_cast
        reduce_mod_char
      rw [val]
      exact zmod_ne_one (by norm_num)
    · have same := (Nat.prime_dvd_prime_iff_eq hq (by norm_num)).mp (hq.dvd_of_dvd_pow hqx)
      subst same
      rw [show (4651012967-1)/17=273588998 by norm_num]
      have val : (5 : ZMod 4651012967) ^ 273588998 = ((1226657812 : ℕ) : ZMod 4651012967) := by
        push_cast
        reduce_mod_char
      rw [val]
      exact zmod_ne_one (by norm_num)
    · have same := (Nat.prime_dvd_prime_iff_eq hq (by norm_num)).mp (hq.dvd_of_dvd_pow hqx)
      subst same
      rw [show (4651012967-1)/3943=1179562 by norm_num]
      have val : (5 : ZMod 4651012967) ^ 1179562 = ((231159441 : ℕ) : ZMod 4651012967) := by
        push_cast
        reduce_mod_char
      rw [val]
      exact zmod_ne_one (by norm_num)
    · have same := (Nat.prime_dvd_prime_iff_eq hq (by norm_num)).mp (hq.dvd_of_dvd_pow hqx)
      subst same
      rw [show (4651012967-1)/34693=134062 by norm_num]
      have val : (5 : ZMod 4651012967) ^ 134062 = ((3498147279 : ℕ) : ZMod 4651012967) := by
        push_cast
        reduce_mod_char
      rw [val]
      exact zmod_ne_one (by norm_num)
theorem cert_4929910764223610387 : Nat.Prime 4929910764223610387 := by
  refine lucas_primality 4929910764223610387 (5 : ZMod 4929910764223610387) ?_ (fun q hq hd => ?_)
  · rw [show 4929910764223610387-1=4929910764223610386 by norm_num]
    reduce_mod_char
  · have mul : 4929910764223610387 - 1 = [2 ^ 1, 13 ^ 2, 31 ^ 1, 101161 ^ 1, 4651012967 ^ 1].prod := by norm_num
    rw [mul] at hd
    obtain ⟨x,hx,hqx⟩ := (Prime.dvd_prod_iff hq.prime).mp hd
    simp only [List.mem_cons,List.mem_nil_iff,or_false] at hx
    rcases hx with rfl | rfl | rfl | rfl | rfl
    · have same := (Nat.prime_dvd_prime_iff_eq hq (by norm_num)).mp (hq.dvd_of_dvd_pow hqx)
      subst same
      rw [show (4929910764223610387-1)/2=2464955382111805193 by norm_num]
      have val : (5 : ZMod 4929910764223610387) ^ 2464955382111805193 = ((4929910764223610386 : ℕ) : ZMod 4929910764223610387) := by
        push_cast
        reduce_mod_char
      rw [val]
      exact zmod_ne_one (by norm_num)
    · have same := (Nat.prime_dvd_prime_iff_eq hq (by norm_num)).mp (hq.dvd_of_dvd_pow hqx)
      subst same
      rw [show (4929910764223610387-1)/13=379223904940277722 by norm_num]
      have val : (5 : ZMod 4929910764223610387) ^ 379223904940277722 = ((386776397614436881 : ℕ) : ZMod 4929910764223610387) := by
        push_cast
        reduce_mod_char
      rw [val]
      exact zmod_ne_one (by norm_num)
    · have same := (Nat.prime_dvd_prime_iff_eq hq (by norm_num)).mp (hq.dvd_of_dvd_pow hqx)
      subst same
      rw [show (4929910764223610387-1)/31=159029379491084206 by norm_num]
      have val : (5 : ZMod 4929910764223610387) ^ 159029379491084206 = ((876272047249366236 : ℕ) : ZMod 4929910764223610387) := by
        push_cast
        reduce_mod_char
      rw [val]
      exact zmod_ne_one (by norm_num)
    · have same := (Nat.prime_dvd_prime_iff_eq hq cert_101161).mp (hq.dvd_of_dvd_pow hqx)
      subst same
      rw [show (4929910764223610387-1)/101161=48733313868226 by norm_num]
      have val : (5 : ZMod 4929910764223610387) ^ 48733313868226 = ((1202432423557561686 : ℕ) : ZMod 4929910764223610387) := by
        push_cast
        reduce_mod_char
      rw [val]
      exact zmod_ne_one (by norm_num)
    · have same := (Nat.prime_dvd_prime_iff_eq hq cert_4651012967).mp (hq.dvd_of_dvd_pow hqx)
      subst same
      rw [show (4929910764223610387-1)/4651012967=1059964958 by norm_num]
      have val : (5 : ZMod 4929910764223610387) ^ 1059964958 = ((419207815607921260 : ℕ) : ZMod 4929910764223610387) := by
        push_cast
        reduce_mod_char
      rw [val]
      exact zmod_ne_one (by norm_num)
theorem cert_101581 : Nat.Prime 101581 := by
  refine lucas_primality 101581 (2 : ZMod 101581) ?_ (fun q hq hd => ?_)
  · rw [show 101581-1=101580 by norm_num]
    reduce_mod_char
  · have mul : 101581 - 1 = [2 ^ 2, 3 ^ 1, 5 ^ 1, 1693 ^ 1].prod := by norm_num
    rw [mul] at hd
    obtain ⟨x,hx,hqx⟩ := (Prime.dvd_prod_iff hq.prime).mp hd
    simp only [List.mem_cons,List.mem_nil_iff,or_false] at hx
    rcases hx with rfl | rfl | rfl | rfl
    · have same := (Nat.prime_dvd_prime_iff_eq hq (by norm_num)).mp (hq.dvd_of_dvd_pow hqx)
      subst same
      rw [show (101581-1)/2=50790 by norm_num]
      have val : (2 : ZMod 101581) ^ 50790 = ((101580 : ℕ) : ZMod 101581) := by
        push_cast
        reduce_mod_char
      rw [val]
      exact zmod_ne_one (by norm_num)
    · have same := (Nat.prime_dvd_prime_iff_eq hq (by norm_num)).mp (hq.dvd_of_dvd_pow hqx)
      subst same
      rw [show (101581-1)/3=33860 by norm_num]
      have val : (2 : ZMod 101581) ^ 33860 = ((59441 : ℕ) : ZMod 101581) := by
        push_cast
        reduce_mod_char
      rw [val]
      exact zmod_ne_one (by norm_num)
    · have same := (Nat.prime_dvd_prime_iff_eq hq (by norm_num)).mp (hq.dvd_of_dvd_pow hqx)
      subst same
      rw [show (101581-1)/5=20316 by norm_num]
      have val : (2 : ZMod 101581) ^ 20316 = ((56785 : ℕ) : ZMod 101581) := by
        push_cast
        reduce_mod_char
      rw [val]
      exact zmod_ne_one (by norm_num)
    · have same := (Nat.prime_dvd_prime_iff_eq hq (by norm_num)).mp (hq.dvd_of_dvd_pow hqx)
      subst same
      rw [show (101581-1)/1693=60 by norm_num]
      have val : (2 : ZMod 101581) ^ 60 = ((43466 : ℕ) : ZMod 101581) := by
        push_cast
        reduce_mod_char
      rw [val]
      exact zmod_ne_one (by norm_num)
theorem cert_22957307 : Nat.Prime 22957307 := by
  refine lucas_primality 22957307 (2 : ZMod 22957307) ?_ (fun q hq hd => ?_)
  · rw [show 22957307-1=22957306 by norm_num]
    reduce_mod_char
  · have mul : 22957307 - 1 = [2 ^ 1, 113 ^ 1, 101581 ^ 1].prod := by norm_num
    rw [mul] at hd
    obtain ⟨x,hx,hqx⟩ := (Prime.dvd_prod_iff hq.prime).mp hd
    simp only [List.mem_cons,List.mem_nil_iff,or_false] at hx
    rcases hx with rfl | rfl | rfl
    · have same := (Nat.prime_dvd_prime_iff_eq hq (by norm_num)).mp (hq.dvd_of_dvd_pow hqx)
      subst same
      rw [show (22957307-1)/2=11478653 by norm_num]
      have val : (2 : ZMod 22957307) ^ 11478653 = ((22957306 : ℕ) : ZMod 22957307) := by
        push_cast
        reduce_mod_char
      rw [val]
      exact zmod_ne_one (by norm_num)
    · have same := (Nat.prime_dvd_prime_iff_eq hq (by norm_num)).mp (hq.dvd_of_dvd_pow hqx)
      subst same
      rw [show (22957307-1)/113=203162 by norm_num]
      have val : (2 : ZMod 22957307) ^ 203162 = ((20228964 : ℕ) : ZMod 22957307) := by
        push_cast
        reduce_mod_char
      rw [val]
      exact zmod_ne_one (by norm_num)
    · have same := (Nat.prime_dvd_prime_iff_eq hq cert_101581).mp (hq.dvd_of_dvd_pow hqx)
      subst same
      rw [show (22957307-1)/101581=226 by norm_num]
      have val : (2 : ZMod 22957307) ^ 226 = ((18596945 : ℕ) : ZMod 22957307) := by
        push_cast
        reduce_mod_char
      rw [val]
      exact zmod_ne_one (by norm_num)
theorem cert_2432188932809 : Nat.Prime 2432188932809 := by
  refine lucas_primality 2432188932809 (3 : ZMod 2432188932809) ?_ (fun q hq hd => ?_)
  · rw [show 2432188932809-1=2432188932808 by norm_num]
    reduce_mod_char
  · have mul : 2432188932809 - 1 = [2 ^ 3, 17 ^ 1, 19 ^ 1, 41 ^ 1, 22957307 ^ 1].prod := by norm_num
    rw [mul] at hd
    obtain ⟨x,hx,hqx⟩ := (Prime.dvd_prod_iff hq.prime).mp hd
    simp only [List.mem_cons,List.mem_nil_iff,or_false] at hx
    rcases hx with rfl | rfl | rfl | rfl | rfl
    · have same := (Nat.prime_dvd_prime_iff_eq hq (by norm_num)).mp (hq.dvd_of_dvd_pow hqx)
      subst same
      rw [show (2432188932809-1)/2=1216094466404 by norm_num]
      have val : (3 : ZMod 2432188932809) ^ 1216094466404 = ((2432188932808 : ℕ) : ZMod 2432188932809) := by
        push_cast
        reduce_mod_char
      rw [val]
      exact zmod_ne_one (by norm_num)
    · have same := (Nat.prime_dvd_prime_iff_eq hq (by norm_num)).mp (hq.dvd_of_dvd_pow hqx)
      subst same
      rw [show (2432188932809-1)/17=143069937224 by norm_num]
      have val : (3 : ZMod 2432188932809) ^ 143069937224 = ((250587381542 : ℕ) : ZMod 2432188932809) := by
        push_cast
        reduce_mod_char
      rw [val]
      exact zmod_ne_one (by norm_num)
    · have same := (Nat.prime_dvd_prime_iff_eq hq (by norm_num)).mp (hq.dvd_of_dvd_pow hqx)
      subst same
      rw [show (2432188932809-1)/19=128009943832 by norm_num]
      have val : (3 : ZMod 2432188932809) ^ 128009943832 = ((1013065432818 : ℕ) : ZMod 2432188932809) := by
        push_cast
        reduce_mod_char
      rw [val]
      exact zmod_ne_one (by norm_num)
    · have same := (Nat.prime_dvd_prime_iff_eq hq (by norm_num)).mp (hq.dvd_of_dvd_pow hqx)
      subst same
      rw [show (2432188932809-1)/41=59321681288 by norm_num]
      have val : (3 : ZMod 2432188932809) ^ 59321681288 = ((840301574809 : ℕ) : ZMod 2432188932809) := by
        push_cast
        reduce_mod_char
      rw [val]
      exact zmod_ne_one (by norm_num)
    · have same := (Nat.prime_dvd_prime_iff_eq hq cert_22957307).mp (hq.dvd_of_dvd_pow hqx)
      subst same
      rw [show (2432188932809-1)/22957307=105944 by norm_num]
      have val : (3 : ZMod 2432188932809) ^ 105944 = ((1624432081126 : ℕ) : ZMod 2432188932809) := by
        push_cast
        reduce_mod_char
      rw [val]
      exact zmod_ne_one (by norm_num)
theorem cert_1050705618973489 : Nat.Prime 1050705618973489 := by
  refine lucas_primality 1050705618973489 (7 : ZMod 1050705618973489) ?_ (fun q hq hd => ?_)
  · rw [show 1050705618973489-1=1050705618973488 by norm_num]
    reduce_mod_char
  · have mul : 1050705618973489 - 1 = [2 ^ 4, 3 ^ 3, 2432188932809 ^ 1].prod := by norm_num
    rw [mul] at hd
    obtain ⟨x,hx,hqx⟩ := (Prime.dvd_prod_iff hq.prime).mp hd
    simp only [List.mem_cons,List.mem_nil_iff,or_false] at hx
    rcases hx with rfl | rfl | rfl
    · have same := (Nat.prime_dvd_prime_iff_eq hq (by norm_num)).mp (hq.dvd_of_dvd_pow hqx)
      subst same
      rw [show (1050705618973489-1)/2=525352809486744 by norm_num]
      have val : (7 : ZMod 1050705618973489) ^ 525352809486744 = ((1050705618973488 : ℕ) : ZMod 1050705618973489) := by
        push_cast
        reduce_mod_char
      rw [val]
      exact zmod_ne_one (by norm_num)
    · have same := (Nat.prime_dvd_prime_iff_eq hq (by norm_num)).mp (hq.dvd_of_dvd_pow hqx)
      subst same
      rw [show (1050705618973489-1)/3=350235206324496 by norm_num]
      have val : (7 : ZMod 1050705618973489) ^ 350235206324496 = ((930838502012717 : ℕ) : ZMod 1050705618973489) := by
        push_cast
        reduce_mod_char
      rw [val]
      exact zmod_ne_one (by norm_num)
    · have same := (Nat.prime_dvd_prime_iff_eq hq cert_2432188932809).mp (hq.dvd_of_dvd_pow hqx)
      subst same
      rw [show (1050705618973489-1)/2432188932809=432 by norm_num]
      have val : (7 : ZMod 1050705618973489) ^ 432 = ((820171737968308 : ℕ) : ZMod 1050705618973489) := by
        push_cast
        reduce_mod_char
      rw [val]
      exact zmod_ne_one (by norm_num)
theorem ban_a_158 {a e : ℕ} {P : Finset ℕ} (hp : ∀ p ∈ P, p.Prime ∧ p ≠ 2)
    (E : (2^a+1)*(1+3^e)*∏p∈P,(p+1) = 2^(a+1)*3^e*∏p∈P,p) : a%(2*158) ≠ 158 := by
  intro ha
  have hd : 2^158+1 ∣ 2^a+1 := by simpa [add_comm] using (one_add_pow_dvd_of_odd_mul (z:=2) (e0:=158) ha)
  obtain ⟨st,se,same,dis,_,_,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h381364611866507317969 : 381364611866507317969 ∈ P := se 381364611866507317969 cert_381364611866507317969 (by decide) (by decide) ((by decide +kernel : 381364611866507317969 ∣ 2^158+1).trans hd)
  exact dis 5 (by decide) (by decide) (by decide) ((by decide +kernel : 5 ∣ 2^158+1).trans hd) 381364611866507317969 h381364611866507317969 (by decide +kernel)

theorem ban_a_169 {a e : ℕ} {P : Finset ℕ} (hp : ∀ p ∈ P, p.Prime ∧ p ≠ 2)
    (E : (2^a+1)*(1+3^e)*∏p∈P,(p+1) = 2^(a+1)*3^e*∏p∈P,p) : a%(2*169) ≠ 169 := by
  intro ha
  have hd : 2^169+1 ∣ 2^a+1 := by simpa [add_comm] using (one_add_pow_dvd_of_odd_mul (z:=2) (e0:=169) ha)
  obtain ⟨st,se,same,dis,_,_,_,_⟩ := facts hp (@prime_dvd_three_pow e) E
  have h2731 : 2731 ∈ P := se 2731 (by norm_num) (by decide) (by decide) ((by decide +kernel : 2731 ∣ 2^169+1).trans hd)
  have h4929910764223610387 : 4929910764223610387 ∈ P := se 4929910764223610387 cert_4929910764223610387 (by decide) (by decide) ((by decide +kernel : 4929910764223610387 ∣ 2^169+1).trans hd)
  have h683 : 683 ∈ P := st 683 (by norm_num) (by decide) (by decide) 2731 h2731 (by decide +kernel)
  have h19 : 19 ∈ P := st 19 (by norm_num) (by decide) (by decide) 683 h683 (by decide +kernel)
  have h1050705618973489 : 1050705618973489 ∈ P := st 1050705618973489 cert_1050705618973489 (by decide) (by decide) 4929910764223610387 h4929910764223610387 (by decide +kernel)
  have irr := same 5 (by decide) (by decide) (by decide) 19 h19 1050705618973489 h1050705618973489 (by decide) (by decide +kernel)
  omega

#print axioms ban_a_169
end Erdos1052.SmallABudget.Rare
