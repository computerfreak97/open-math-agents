import Temp1052Support7Data
namespace Erdos1052.Support7
set_option maxRecDepth 12000
set_option maxHeartbeats 3000000
theorem transitions : good.all (fun c => good.all (fun p => decide (c ∣ p+1 → W c * β p ≤ β c))) := by decide +kernel

#print axioms transitions
end Erdos1052.Support7
