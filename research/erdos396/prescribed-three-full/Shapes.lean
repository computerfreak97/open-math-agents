import Mathlib

namespace PrescribedThreeRows

structure Shape where
  d : Nat
  e : Nat
  modulus : Nat
  a : Nat
  b : Nat
  c : Nat
  residue : Nat
  deriving DecidableEq, Inhabited

def lost (s : Shape) (r : Nat) (positive : Bool) (unit : Nat) : Bool :=
  let m := s.modulus
  let delta := if positive then s.residue + m - r % m else s.residue + r
  let z := (delta * unit)^2 % m
  !((2*z > m) || (2*z == m && positive) || (z == 0 && !positive))

def certified (s : Shape) : Bool :=
  let m := s.modulus
  let units := (List.range m).filter (fun u => Nat.gcd u m == 1)
  let counts := [s.a,s.b,s.c].flatMap fun r =>
    [units.countP (lost s r true), units.countP (lost s r false)]
  0 < s.a && s.a < s.b && s.b < s.c && 0 < m && s.residue < m &&
  s.a^2 + m*s.d == s.b^2 && s.a^2 + m*s.e == s.c^2 &&
  s.residue^2 % m == s.a^2 % m && counts.sum - counts.foldl max 0 ≤ units.length

set_option maxRecDepth 12000
set_option maxHeartbeats 6000000

theorem checked0 : certified ⟨1, 2, 840, 1, 29, 41, 391⟩ = true := by decide +kernel
theorem checked1 : certified ⟨1, 3, 168, 11, 17, 25, 67⟩ = true := by decide +kernel
theorem checked2 : certified ⟨1, 4, 840, 11, 31, 59, 361⟩ = true := by decide +kernel
theorem checked3 : certified ⟨1, 5, 840, 29, 41, 71, 379⟩ = true := by decide +kernel
theorem checked4 : certified ⟨1, 6, 840, 1, 29, 71, 419⟩ = true := by decide +kernel
theorem checked5 : certified ⟨1, 7, 24, 1, 5, 13, 7⟩ = true := by decide +kernel
theorem checked6 : certified ⟨1, 8, 408, 31, 37, 65, 139⟩ = true := by decide +kernel
theorem checked7 : certified ⟨1, 9, 264, 5, 17, 49, 115⟩ = true := by decide +kernel
theorem checked8 : certified ⟨1, 10, 2760, 31, 61, 169, 751⟩ = true := by decide +kernel
theorem checked9 : certified ⟨1, 11, 24, 5, 7, 17, 11⟩ = true := by decide +kernel
theorem checked10 : certified ⟨1, 12, 24, 1, 5, 17, 11⟩ = true := by decide +kernel
theorem checked11 : certified ⟨1, 13, 552, 43, 49, 95, 181⟩ = true := by decide +kernel
theorem checked12 : certified ⟨1, 14, 24, 5, 7, 19, 1⟩ = true := by decide +kernel
theorem checked13 : certified ⟨1, 15, 408, 11, 23, 79, 181⟩ = true := by decide +kernel
theorem checked14 : certified ⟨1, 16, 840, 209, 211, 239, 139⟩ = true := by decide +kernel
theorem checked15 : certified ⟨1, 17, 840, 67, 73, 137, 283⟩ = true := by decide +kernel
theorem checked16 : certified ⟨1, 18, 888, 71, 77, 145, 367⟩ = true := by decide +kernel
theorem checked17 : certified ⟨2, 3, 840, 53, 67, 73, 277⟩ = true := by decide +kernel
theorem checked18 : certified ⟨2, 4, 2640, 7, 73, 103, 1217⟩ = true := by decide +kernel
theorem checked19 : certified ⟨2, 5, 2640, 31, 79, 119, 1201⟩ = true := by decide +kernel
theorem checked20 : certified ⟨2, 6, 840, 1, 41, 71, 349⟩ = true := by decide +kernel
theorem checked21 : certified ⟨2, 7, 840, 137, 143, 157, 353⟩ = true := by decide +kernel
theorem checked22 : certified ⟨2, 8, 840, 13, 43, 83, 407⟩ = true := by decide +kernel
theorem checked23 : certified ⟨2, 9, 312, 1, 25, 53, 103⟩ = true := by decide +kernel
theorem checked24 : certified ⟨2, 10, 6, 2, 4, 8, 4⟩ = true := by decide +kernel
theorem checked25 : certified ⟨2, 11, 2760, 49, 89, 181, 871⟩ = true := by decide +kernel
theorem checked26 : certified ⟨2, 12, 840, 23, 47, 103, 373⟩ = true := by decide +kernel
theorem checked27 : certified ⟨2, 13, 408, 5, 29, 73, 175⟩ = true := by decide +kernel
theorem checked28 : certified ⟨2, 14, 408, 47, 55, 89, 149⟩ = true := by decide +kernel
theorem checked29 : certified ⟨2, 15, 840, 13, 43, 113, 377⟩ = true := by decide +kernel
theorem checked30 : certified ⟨2, 16, 6, 2, 4, 10, 2⟩ = true := by decide +kernel
theorem checked31 : certified ⟨2, 17, 24, 11, 13, 23, 5⟩ = true := by decide +kernel
theorem checked32 : certified ⟨2, 18, 42, 20, 22, 34, 8⟩ = true := by decide +kernel
theorem checked33 : certified ⟨3, 4, 264, 13, 31, 35, 97⟩ = true := by decide +kernel
theorem checked34 : certified ⟨3, 5, 264, 7, 29, 37, 103⟩ = true := by decide +kernel
theorem checked35 : certified ⟨3, 6, 840, 17, 53, 73, 403⟩ = true := by decide +kernel
theorem checked36 : certified ⟨3, 7, 840, 83, 97, 113, 307⟩ = true := by decide +kernel
theorem checked37 : certified ⟨3, 8, 456, 29, 47, 67, 181⟩ = true := by decide +kernel
theorem checked38 : certified ⟨3, 9, 2040, 143, 163, 197, 823⟩ = true := by decide +kernel
theorem checked39 : certified ⟨3, 10, 8, 1, 5, 9, 3⟩ = true := by decide +kernel
theorem checked40 : certified ⟨3, 11, 840, 31, 59, 101, 389⟩ = true := by decide +kernel
theorem checked41 : certified ⟨3, 12, 2640, 19, 91, 179, 1141⟩ = true := by decide +kernel
theorem checked42 : certified ⟨3, 13, 24, 7, 11, 19, 1⟩ = true := by decide +kernel
theorem checked43 : certified ⟨3, 14, 456, 29, 47, 85, 199⟩ = true := by decide +kernel
theorem checked44 : certified ⟨3, 15, 56, 1, 13, 29, 27⟩ = true := by decide +kernel
theorem checked45 : certified ⟨3, 16, 840, 61, 79, 131, 289⟩ = true := by decide +kernel
theorem checked46 : certified ⟨3, 17, 312, 5, 31, 73, 83⟩ = true := by decide +kernel
theorem checked47 : certified ⟨3, 18, 264, 97, 101, 119, 35⟩ = true := by decide +kernel
theorem checked48 : certified ⟨4, 5, 2760, 29, 109, 121, 811⟩ = true := by decide +kernel
theorem checked49 : certified ⟨4, 6, 264, 25, 41, 47, 107⟩ = true := by decide +kernel
theorem checked50 : certified ⟨4, 7, 840, 19, 61, 79, 289⟩ = true := by decide +kernel
theorem checked51 : certified ⟨4, 8, 6, 1, 5, 7, 5⟩ = true := by decide +kernel
theorem checked52 : certified ⟨4, 9, 840, 19, 61, 89, 331⟩ = true := by decide +kernel
theorem checked53 : certified ⟨4, 10, 264, 13, 35, 53, 119⟩ = true := by decide +kernel
theorem checked54 : certified ⟨4, 11, 456, 5, 43, 71, 157⟩ = true := by decide +kernel
theorem checked55 : certified ⟨4, 12, 840, 11, 59, 101, 409⟩ = true := by decide +kernel
theorem checked56 : certified ⟨4, 13, 24, 23, 25, 29, 7⟩ = true := by decide +kernel
theorem checked57 : certified ⟨4, 14, 312, 11, 37, 67, 89⟩ = true := by decide +kernel
theorem checked58 : certified ⟨4, 15, 2040, 103, 137, 203, 883⟩ = true := by decide +kernel
theorem checked59 : certified ⟨4, 16, 6, 5, 7, 11, 1⟩ = true := by decide +kernel
theorem checked60 : certified ⟨4, 17, 840, 19, 61, 121, 331⟩ = true := by decide +kernel
theorem checked61 : certified ⟨4, 18, 840, 113, 127, 167, 323⟩ = true := by decide +kernel
theorem checked62 : certified ⟨5, 6, 408, 19, 49, 53, 151⟩ = true := by decide +kernel
theorem checked63 : certified ⟨5, 7, 24, 1, 11, 13, 7⟩ = true := by decide +kernel
theorem checked64 : certified ⟨5, 8, 24, 13, 17, 19, 11⟩ = true := by decide +kernel
theorem checked65 : certified ⟨5, 9, 456, 11, 49, 65, 163⟩ = true := by decide +kernel
theorem checked66 : certified ⟨5, 10, 264, 49, 61, 71, 83⟩ = true := by decide +kernel
theorem checked67 : certified ⟨5, 11, 456, 47, 67, 85, 161⟩ = true := by decide +kernel
theorem checked68 : certified ⟨5, 12, 264, 61, 71, 83, 49⟩ = true := by decide +kernel
theorem checked69 : certified ⟨5, 13, 264, 7, 37, 59, 73⟩ = true := by decide +kernel
theorem checked70 : certified ⟨5, 14, 8, 3, 7, 11, 1⟩ = true := by decide +kernel
theorem checked71 : certified ⟨5, 15, 264, 23, 43, 67, 89⟩ = true := by decide +kernel
theorem checked72 : certified ⟨5, 16, 840, 61, 89, 131, 359⟩ = true := by decide +kernel
theorem checked73 : certified ⟨5, 17, 264, 49, 61, 83, 71⟩ = true := by decide +kernel
theorem checked74 : certified ⟨5, 18, 840, 169, 181, 209, 239⟩ = true := by decide +kernel
theorem checked75 : certified ⟨6, 7, 456, 17, 55, 59, 169⟩ = true := by decide +kernel
theorem checked76 : certified ⟨6, 8, 312, 23, 49, 55, 101⟩ = true := by decide +kernel
theorem checked77 : certified ⟨6, 9, 840, 43, 83, 97, 307⟩ = true := by decide +kernel
theorem checked78 : certified ⟨6, 10, 8, 1, 7, 9, 3⟩ = true := by decide +kernel
theorem checked79 : certified ⟨6, 11, 24, 5, 13, 17, 11⟩ = true := by decide +kernel
theorem checked80 : certified ⟨6, 12, 120, 31, 41, 49, 19⟩ = true := by decide +kernel
theorem checked81 : certified ⟨6, 13, 840, 43, 83, 113, 307⟩ = true := by decide +kernel
theorem checked82 : certified ⟨6, 14, 2640, 17, 127, 193, 1127⟩ = true := by decide +kernel
theorem checked83 : certified ⟨6, 15, 2760, 157, 203, 257, 1177⟩ = true := by decide +kernel
theorem checked84 : certified ⟨6, 16, 42, 2, 16, 26, 40⟩ = true := by decide +kernel
theorem checked85 : certified ⟨6, 17, 696, 7, 65, 109, 283⟩ = true := by decide +kernel
theorem checked86 : certified ⟨6, 18, 1848, 219, 243, 285, 681⟩ = true := by decide +kernel
theorem checked87 : certified ⟨7, 8, 2040, 223, 253, 257, 763⟩ = true := by decide +kernel
theorem checked88 : certified ⟨7, 9, 408, 37, 65, 71, 167⟩ = true := by decide +kernel
theorem checked89 : certified ⟨7, 10, 1560, 61, 121, 139, 511⟩ = true := by decide +kernel
theorem checked90 : certified ⟨7, 11, 840, 83, 113, 127, 337⟩ = true := by decide +kernel
theorem checked91 : certified ⟨7, 12, 24, 1, 13, 17, 7⟩ = true := by decide +kernel
theorem checked92 : certified ⟨7, 13, 408, 25, 59, 77, 179⟩ = true := by decide +kernel
theorem checked93 : certified ⟨7, 14, 840, 49, 91, 119, 301⟩ = true := by decide +kernel
theorem checked94 : certified ⟨7, 15, 888, 53, 95, 127, 349⟩ = true := by decide +kernel
theorem checked95 : certified ⟨7, 16, 264, 1, 43, 65, 67⟩ = true := by decide +kernel
theorem checked96 : certified ⟨7, 17, 840, 19, 79, 121, 229⟩ = true := by decide +kernel
theorem checked97 : certified ⟨7, 18, 8, 5, 9, 13, 3⟩ = true := by decide +kernel
theorem checked98 : certified ⟨8, 9, 600, 23, 73, 77, 223⟩ = true := by decide +kernel
theorem checked99 : certified ⟨8, 10, 42, 8, 20, 22, 34⟩ = true := by decide +kernel
theorem checked100 : certified ⟨8, 11, 840, 13, 83, 97, 407⟩ = true := by decide +kernel
theorem checked101 : certified ⟨8, 12, 42, 5, 19, 23, 37⟩ = true := by decide +kernel
theorem checked102 : certified ⟨8, 13, 264, 17, 49, 61, 83⟩ = true := by decide +kernel
theorem checked103 : certified ⟨8, 14, 6, 4, 8, 10, 2⟩ = true := by decide +kernel
theorem checked104 : certified ⟨8, 15, 264, 37, 59, 73, 95⟩ = true := by decide +kernel
theorem checked105 : certified ⟨8, 16, 42, 17, 25, 31, 11⟩ = true := by decide +kernel
theorem checked106 : certified ⟨8, 17, 840, 89, 121, 149, 299⟩ = true := by decide +kernel
theorem checked107 : certified ⟨8, 18, 264, 17, 49, 71, 83⟩ = true := by decide +kernel
theorem checked108 : certified ⟨9, 10, 264, 43, 65, 67, 89⟩ = true := by decide +kernel
theorem checked109 : certified ⟨9, 11, 456, 35, 73, 79, 149⟩ = true := by decide +kernel
theorem checked110 : certified ⟨9, 12, 168, 47, 61, 65, 19⟩ = true := by decide +kernel
theorem checked111 : certified ⟨9, 13, 840, 43, 97, 113, 307⟩ = true := by decide +kernel
theorem checked112 : certified ⟨9, 14, 264, 5, 49, 61, 71⟩ = true := by decide +kernel
theorem checked113 : certified ⟨9, 15, 48, 3, 21, 27, 21⟩ = true := by decide +kernel
theorem checked114 : certified ⟨9, 16, 984, 55, 109, 137, 355⟩ = true := by decide +kernel
theorem checked115 : certified ⟨9, 17, 840, 19, 89, 121, 331⟩ = true := by decide +kernel
theorem checked116 : certified ⟨9, 18, 840, 3, 87, 123, 333⟩ = true := by decide +kernel
theorem checked117 : certified ⟨10, 11, 840, 47, 103, 107, 317⟩ = true := by decide +kernel
theorem checked118 : certified ⟨10, 12, 552, 49, 89, 95, 227⟩ = true := by decide +kernel
theorem checked119 : certified ⟨10, 13, 24, 7, 17, 19, 1⟩ = true := by decide +kernel
theorem checked120 : certified ⟨10, 14, 2760, 31, 169, 199, 889⟩ = true := by decide +kernel
theorem checked121 : certified ⟨10, 15, 240, 25, 55, 65, 95⟩ = true := by decide +kernel
theorem checked122 : certified ⟨10, 16, 6, 2, 8, 10, 4⟩ = true := by decide +kernel
theorem checked123 : certified ⟨10, 17, 24, 11, 19, 23, 5⟩ = true := by decide +kernel
theorem checked124 : certified ⟨10, 18, 168, 101, 109, 115, 59⟩ = true := by decide +kernel
theorem checked125 : certified ⟨11, 12, 840, 37, 103, 107, 313⟩ = true := by decide +kernel
theorem checked126 : certified ⟨11, 13, 840, 31, 101, 109, 319⟩ = true := by decide +kernel
theorem checked127 : certified ⟨11, 14, 24, 5, 17, 19, 11⟩ = true := by decide +kernel
theorem checked128 : certified ⟨11, 15, 888, 29, 103, 119, 325⟩ = true := by decide +kernel
theorem checked129 : certified ⟨11, 16, 840, 139, 169, 181, 251⟩ = true := by decide +kernel
theorem checked130 : certified ⟨11, 17, 840, 89, 131, 149, 359⟩ = true := by decide +kernel
theorem checked131 : certified ⟨11, 18, 912, 197, 221, 235, 259⟩ = true := by decide +kernel
theorem checked132 : certified ⟨12, 13, 888, 35, 109, 113, 331⟩ = true := by decide +kernel
theorem checked133 : certified ⟨12, 14, 840, 11, 101, 109, 319⟩ = true := by decide +kernel
theorem checked134 : certified ⟨12, 15, 264, 79, 97, 101, 31⟩ = true := by decide +kernel
theorem checked135 : certified ⟨12, 16, 15, 4, 14, 16, 11⟩ = true := by decide +kernel
theorem checked136 : certified ⟨12, 17, 264, 91, 107, 113, 41⟩ = true := by decide +kernel
theorem checked137 : certified ⟨12, 18, 2760, 43, 187, 227, 733⟩ = true := by decide +kernel
theorem checked138 : certified ⟨13, 14, 840, 181, 209, 211, 139⟩ = true := by decide +kernel
theorem checked139 : certified ⟨13, 15, 1032, 47, 125, 133, 391⟩ = true := by decide +kernel
theorem checked140 : certified ⟨13, 16, 792, 277, 295, 299, 97⟩ = true := by decide +kernel
theorem checked141 : certified ⟨13, 17, 1032, 35, 121, 137, 379⟩ = true := by decide +kernel
theorem checked142 : certified ⟨13, 18, 264, 17, 61, 71, 83⟩ = true := by decide +kernel
theorem checked143 : certified ⟨14, 15, 264, 23, 65, 67, 89⟩ = true := by decide +kernel
theorem checked144 : certified ⟨14, 16, 696, 55, 113, 119, 293⟩ = true := by decide +kernel
theorem checked145 : certified ⟨14, 17, 2760, 13, 197, 217, 703⟩ = true := by decide +kernel
theorem checked146 : certified ⟨14, 18, 204, 37, 65, 71, 31⟩ = true := by decide +kernel
theorem checked147 : certified ⟨15, 16, 456, 77, 113, 115, 191⟩ = true := by decide +kernel
theorem checked148 : certified ⟨15, 17, 1176, 53, 143, 151, 445⟩ = true := by decide +kernel
theorem checked149 : certified ⟨15, 18, 1672, 127, 203, 215, 621⟩ = true := by decide +kernel
theorem checked150 : certified ⟨16, 17, 1176, 47, 145, 149, 439⟩ = true := by decide +kernel
theorem checked151 : certified ⟨16, 18, 840, 73, 137, 143, 347⟩ = true := by decide +kernel
theorem checked152 : certified ⟨17, 18, 312, 25, 77, 79, 131⟩ = true := by decide +kernel

def shapes : List Shape := [
  ⟨1, 2, 840, 1, 29, 41, 391⟩,
  ⟨1, 3, 168, 11, 17, 25, 67⟩,
  ⟨1, 4, 840, 11, 31, 59, 361⟩,
  ⟨1, 5, 840, 29, 41, 71, 379⟩,
  ⟨1, 6, 840, 1, 29, 71, 419⟩,
  ⟨1, 7, 24, 1, 5, 13, 7⟩,
  ⟨1, 8, 408, 31, 37, 65, 139⟩,
  ⟨1, 9, 264, 5, 17, 49, 115⟩,
  ⟨1, 10, 2760, 31, 61, 169, 751⟩,
  ⟨1, 11, 24, 5, 7, 17, 11⟩,
  ⟨1, 12, 24, 1, 5, 17, 11⟩,
  ⟨1, 13, 552, 43, 49, 95, 181⟩,
  ⟨1, 14, 24, 5, 7, 19, 1⟩,
  ⟨1, 15, 408, 11, 23, 79, 181⟩,
  ⟨1, 16, 840, 209, 211, 239, 139⟩,
  ⟨1, 17, 840, 67, 73, 137, 283⟩,
  ⟨1, 18, 888, 71, 77, 145, 367⟩,
  ⟨2, 3, 840, 53, 67, 73, 277⟩,
  ⟨2, 4, 2640, 7, 73, 103, 1217⟩,
  ⟨2, 5, 2640, 31, 79, 119, 1201⟩,
  ⟨2, 6, 840, 1, 41, 71, 349⟩,
  ⟨2, 7, 840, 137, 143, 157, 353⟩,
  ⟨2, 8, 840, 13, 43, 83, 407⟩,
  ⟨2, 9, 312, 1, 25, 53, 103⟩,
  ⟨2, 10, 6, 2, 4, 8, 4⟩,
  ⟨2, 11, 2760, 49, 89, 181, 871⟩,
  ⟨2, 12, 840, 23, 47, 103, 373⟩,
  ⟨2, 13, 408, 5, 29, 73, 175⟩,
  ⟨2, 14, 408, 47, 55, 89, 149⟩,
  ⟨2, 15, 840, 13, 43, 113, 377⟩,
  ⟨2, 16, 6, 2, 4, 10, 2⟩,
  ⟨2, 17, 24, 11, 13, 23, 5⟩,
  ⟨2, 18, 42, 20, 22, 34, 8⟩,
  ⟨3, 4, 264, 13, 31, 35, 97⟩,
  ⟨3, 5, 264, 7, 29, 37, 103⟩,
  ⟨3, 6, 840, 17, 53, 73, 403⟩,
  ⟨3, 7, 840, 83, 97, 113, 307⟩,
  ⟨3, 8, 456, 29, 47, 67, 181⟩,
  ⟨3, 9, 2040, 143, 163, 197, 823⟩,
  ⟨3, 10, 8, 1, 5, 9, 3⟩,
  ⟨3, 11, 840, 31, 59, 101, 389⟩,
  ⟨3, 12, 2640, 19, 91, 179, 1141⟩,
  ⟨3, 13, 24, 7, 11, 19, 1⟩,
  ⟨3, 14, 456, 29, 47, 85, 199⟩,
  ⟨3, 15, 56, 1, 13, 29, 27⟩,
  ⟨3, 16, 840, 61, 79, 131, 289⟩,
  ⟨3, 17, 312, 5, 31, 73, 83⟩,
  ⟨3, 18, 264, 97, 101, 119, 35⟩,
  ⟨4, 5, 2760, 29, 109, 121, 811⟩,
  ⟨4, 6, 264, 25, 41, 47, 107⟩,
  ⟨4, 7, 840, 19, 61, 79, 289⟩,
  ⟨4, 8, 6, 1, 5, 7, 5⟩,
  ⟨4, 9, 840, 19, 61, 89, 331⟩,
  ⟨4, 10, 264, 13, 35, 53, 119⟩,
  ⟨4, 11, 456, 5, 43, 71, 157⟩,
  ⟨4, 12, 840, 11, 59, 101, 409⟩,
  ⟨4, 13, 24, 23, 25, 29, 7⟩,
  ⟨4, 14, 312, 11, 37, 67, 89⟩,
  ⟨4, 15, 2040, 103, 137, 203, 883⟩,
  ⟨4, 16, 6, 5, 7, 11, 1⟩,
  ⟨4, 17, 840, 19, 61, 121, 331⟩,
  ⟨4, 18, 840, 113, 127, 167, 323⟩,
  ⟨5, 6, 408, 19, 49, 53, 151⟩,
  ⟨5, 7, 24, 1, 11, 13, 7⟩,
  ⟨5, 8, 24, 13, 17, 19, 11⟩,
  ⟨5, 9, 456, 11, 49, 65, 163⟩,
  ⟨5, 10, 264, 49, 61, 71, 83⟩,
  ⟨5, 11, 456, 47, 67, 85, 161⟩,
  ⟨5, 12, 264, 61, 71, 83, 49⟩,
  ⟨5, 13, 264, 7, 37, 59, 73⟩,
  ⟨5, 14, 8, 3, 7, 11, 1⟩,
  ⟨5, 15, 264, 23, 43, 67, 89⟩,
  ⟨5, 16, 840, 61, 89, 131, 359⟩,
  ⟨5, 17, 264, 49, 61, 83, 71⟩,
  ⟨5, 18, 840, 169, 181, 209, 239⟩,
  ⟨6, 7, 456, 17, 55, 59, 169⟩,
  ⟨6, 8, 312, 23, 49, 55, 101⟩,
  ⟨6, 9, 840, 43, 83, 97, 307⟩,
  ⟨6, 10, 8, 1, 7, 9, 3⟩,
  ⟨6, 11, 24, 5, 13, 17, 11⟩,
  ⟨6, 12, 120, 31, 41, 49, 19⟩,
  ⟨6, 13, 840, 43, 83, 113, 307⟩,
  ⟨6, 14, 2640, 17, 127, 193, 1127⟩,
  ⟨6, 15, 2760, 157, 203, 257, 1177⟩,
  ⟨6, 16, 42, 2, 16, 26, 40⟩,
  ⟨6, 17, 696, 7, 65, 109, 283⟩,
  ⟨6, 18, 1848, 219, 243, 285, 681⟩,
  ⟨7, 8, 2040, 223, 253, 257, 763⟩,
  ⟨7, 9, 408, 37, 65, 71, 167⟩,
  ⟨7, 10, 1560, 61, 121, 139, 511⟩,
  ⟨7, 11, 840, 83, 113, 127, 337⟩,
  ⟨7, 12, 24, 1, 13, 17, 7⟩,
  ⟨7, 13, 408, 25, 59, 77, 179⟩,
  ⟨7, 14, 840, 49, 91, 119, 301⟩,
  ⟨7, 15, 888, 53, 95, 127, 349⟩,
  ⟨7, 16, 264, 1, 43, 65, 67⟩,
  ⟨7, 17, 840, 19, 79, 121, 229⟩,
  ⟨7, 18, 8, 5, 9, 13, 3⟩,
  ⟨8, 9, 600, 23, 73, 77, 223⟩,
  ⟨8, 10, 42, 8, 20, 22, 34⟩,
  ⟨8, 11, 840, 13, 83, 97, 407⟩,
  ⟨8, 12, 42, 5, 19, 23, 37⟩,
  ⟨8, 13, 264, 17, 49, 61, 83⟩,
  ⟨8, 14, 6, 4, 8, 10, 2⟩,
  ⟨8, 15, 264, 37, 59, 73, 95⟩,
  ⟨8, 16, 42, 17, 25, 31, 11⟩,
  ⟨8, 17, 840, 89, 121, 149, 299⟩,
  ⟨8, 18, 264, 17, 49, 71, 83⟩,
  ⟨9, 10, 264, 43, 65, 67, 89⟩,
  ⟨9, 11, 456, 35, 73, 79, 149⟩,
  ⟨9, 12, 168, 47, 61, 65, 19⟩,
  ⟨9, 13, 840, 43, 97, 113, 307⟩,
  ⟨9, 14, 264, 5, 49, 61, 71⟩,
  ⟨9, 15, 48, 3, 21, 27, 21⟩,
  ⟨9, 16, 984, 55, 109, 137, 355⟩,
  ⟨9, 17, 840, 19, 89, 121, 331⟩,
  ⟨9, 18, 840, 3, 87, 123, 333⟩,
  ⟨10, 11, 840, 47, 103, 107, 317⟩,
  ⟨10, 12, 552, 49, 89, 95, 227⟩,
  ⟨10, 13, 24, 7, 17, 19, 1⟩,
  ⟨10, 14, 2760, 31, 169, 199, 889⟩,
  ⟨10, 15, 240, 25, 55, 65, 95⟩,
  ⟨10, 16, 6, 2, 8, 10, 4⟩,
  ⟨10, 17, 24, 11, 19, 23, 5⟩,
  ⟨10, 18, 168, 101, 109, 115, 59⟩,
  ⟨11, 12, 840, 37, 103, 107, 313⟩,
  ⟨11, 13, 840, 31, 101, 109, 319⟩,
  ⟨11, 14, 24, 5, 17, 19, 11⟩,
  ⟨11, 15, 888, 29, 103, 119, 325⟩,
  ⟨11, 16, 840, 139, 169, 181, 251⟩,
  ⟨11, 17, 840, 89, 131, 149, 359⟩,
  ⟨11, 18, 912, 197, 221, 235, 259⟩,
  ⟨12, 13, 888, 35, 109, 113, 331⟩,
  ⟨12, 14, 840, 11, 101, 109, 319⟩,
  ⟨12, 15, 264, 79, 97, 101, 31⟩,
  ⟨12, 16, 15, 4, 14, 16, 11⟩,
  ⟨12, 17, 264, 91, 107, 113, 41⟩,
  ⟨12, 18, 2760, 43, 187, 227, 733⟩,
  ⟨13, 14, 840, 181, 209, 211, 139⟩,
  ⟨13, 15, 1032, 47, 125, 133, 391⟩,
  ⟨13, 16, 792, 277, 295, 299, 97⟩,
  ⟨13, 17, 1032, 35, 121, 137, 379⟩,
  ⟨13, 18, 264, 17, 61, 71, 83⟩,
  ⟨14, 15, 264, 23, 65, 67, 89⟩,
  ⟨14, 16, 696, 55, 113, 119, 293⟩,
  ⟨14, 17, 2760, 13, 197, 217, 703⟩,
  ⟨14, 18, 204, 37, 65, 71, 31⟩,
  ⟨15, 16, 456, 77, 113, 115, 191⟩,
  ⟨15, 17, 1176, 53, 143, 151, 445⟩,
  ⟨15, 18, 1672, 127, 203, 215, 621⟩,
  ⟨16, 17, 1176, 47, 145, 149, 439⟩,
  ⟨16, 18, 840, 73, 137, 143, 347⟩,
  ⟨17, 18, 312, 25, 77, 79, 131⟩]

theorem covers : shapes.map (fun s => (s.d,s.e)) =
  (List.range 19).flatMap (fun d => ((List.range 19).filter (fun e => 0 < d && d < e)).map (fun e => (d,e))) := by decide +kernel

theorem all_certified : shapes.all certified = true := by
  simp only [shapes, List.all_cons, List.all_nil, checked0, checked1, checked2, checked3, checked4, checked5, checked6, checked7, checked8, checked9, checked10, checked11, checked12, checked13, checked14, checked15, checked16, checked17, checked18, checked19, checked20, checked21, checked22, checked23, checked24, checked25, checked26, checked27, checked28, checked29, checked30, checked31, checked32, checked33, checked34, checked35, checked36, checked37, checked38, checked39, checked40, checked41, checked42, checked43, checked44, checked45, checked46, checked47, checked48, checked49, checked50, checked51, checked52, checked53, checked54, checked55, checked56, checked57, checked58, checked59, checked60, checked61, checked62, checked63, checked64, checked65, checked66, checked67, checked68, checked69, checked70, checked71, checked72, checked73, checked74, checked75, checked76, checked77, checked78, checked79, checked80, checked81, checked82, checked83, checked84, checked85, checked86, checked87, checked88, checked89, checked90, checked91, checked92, checked93, checked94, checked95, checked96, checked97, checked98, checked99, checked100, checked101, checked102, checked103, checked104, checked105, checked106, checked107, checked108, checked109, checked110, checked111, checked112, checked113, checked114, checked115, checked116, checked117, checked118, checked119, checked120, checked121, checked122, checked123, checked124, checked125, checked126, checked127, checked128, checked129, checked130, checked131, checked132, checked133, checked134, checked135, checked136, checked137, checked138, checked139, checked140, checked141, checked142, checked143, checked144, checked145, checked146, checked147, checked148, checked149, checked150, checked151, checked152, Bool.and_self]

#print axioms all_certified
#print axioms covers

end PrescribedThreeRows
