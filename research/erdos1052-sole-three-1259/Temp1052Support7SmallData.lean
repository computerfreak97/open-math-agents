import Temp1052Support7Data
namespace Erdos1052.Support7
set_option maxRecDepth 12000
set_option maxHeartbeats 3000000
theorem small_data : good.all (fun p => decide (p.Prime ∧ 3 < p ∧ p ≤ 1000 ∧ W p ≤ β p ∧ β p ≤ B p ∧
    W p*B (firstAfter p) ≤ β p)) := by decide +kernel

#print axioms small_data
end Erdos1052.Support7
