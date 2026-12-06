import LeanVerify.Invariants
namespace LeanVerify
theorem kuka_heavy_precision_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : kuka_heavy_precisionMint st amt val = none := by
  simp [kuka_heavy_precisionMint, hLock]

theorem kuka_heavy_precision_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * kuka_heavy_precisionUnitCostWei) : kuka_heavy_precisionMint st amt val = none := by
  unfold kuka_heavy_precisionMint
  simp [Nat.not_le_of_lt hUnder]

theorem kuka_heavy_precision_zero_owner_rejected (st : ContractState) :
    kuka_heavy_precisionAcceptOwner st 0 = none := by
  simp [kuka_heavy_precisionAcceptOwner]
end LeanVerify
