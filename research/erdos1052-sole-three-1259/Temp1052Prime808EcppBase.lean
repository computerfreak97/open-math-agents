import Temp1052BinarySmallPrimes
namespace Erdos1052.BinaryRootCert
theorem prime_245223254339929543 : Nat.Prime 245223254339929543 := prime_cert%
  [small {3; 5; 31; 293; 947},
   pock3 (75641, 3, 1, 0, 2 ^ 3 * 5 * 31),
   pock3 (22513441999, 3, 1, 0, 2 * 3 * 293 * 947),
   pock3 (540322607977, 7, 1, 0, 2 ^ 3 * 3 * 22513441999),
   pock3 (245223254339929543, 3, 1, 0, 2 * 3 * 75641 * 540322607977)]
theorem endpoint : Nat.Prime 245223254339929543 := prime_245223254339929543
end Erdos1052.BinaryRootCert
