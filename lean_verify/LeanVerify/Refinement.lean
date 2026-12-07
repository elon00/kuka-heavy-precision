import LeanVerify.Correctness
namespace LeanVerify
def kuka_heavy_precisionInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (kuka_heavy_precisionMint kuka_heavy_precisionInit 2 (2 * kuka_heavy_precisionUnitCostWei)).isSome = true := by decide
example : kuka_heavy_precisionMint { kuka_heavy_precisionInit with locked := 2 } 1 kuka_heavy_precisionUnitCostWei = none := by decide
example : kuka_heavy_precisionAcceptOwner kuka_heavy_precisionInit 0 = none := by decide
end LeanVerify
