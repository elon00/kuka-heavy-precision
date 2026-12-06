import LeanVerify.Security
namespace LeanVerify
theorem kuka_heavy_precision_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : kuka_heavy_precisionMint st amt val = some st') :
    st'.totalSupply <= kuka_heavy_precisionMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold kuka_heavy_precisionMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem kuka_heavy_precision_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : kuka_heavy_precisionMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold kuka_heavy_precisionMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
