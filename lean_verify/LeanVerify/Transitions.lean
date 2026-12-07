import LeanVerify.State
namespace LeanVerify
def kuka_heavy_precisionMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * kuka_heavy_precisionUnitCostWei then none
  else if st.totalSupply + amount > kuka_heavy_precisionMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def kuka_heavy_precisionAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify
