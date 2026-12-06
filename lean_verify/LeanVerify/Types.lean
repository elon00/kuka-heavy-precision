-- Grounded in kuka-heavy-precision (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def kuka_heavy_precisionUnitCostWei : Nat := 100000
def kuka_heavy_precisionMaxCap : Nat := 10000
def kuka_heavy_precisionDecimals : Nat := 18
inductive KukaHeavyPrecisionErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
