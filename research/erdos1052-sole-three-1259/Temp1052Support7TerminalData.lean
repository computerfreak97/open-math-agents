import Temp1052Support7Data
namespace Erdos1052.Support7
set_option maxRecDepth 12000
set_option maxHeartbeats 3000000
theorem terminal_data : good.all (fun p => roots.contains p || good.any (fun c => decide (c ∣ p+1))) := by decide +kernel

#print axioms terminal_data
end Erdos1052.Support7
