import Temp1052Support5Data
namespace Erdos1052.Support5
set_option maxRecDepth 12000
set_option maxHeartbeats 3000000
theorem root_data : roots.all (fun p => decide (1≤β p)) := by decide +kernel

#print axioms root_data
end Erdos1052.Support5
