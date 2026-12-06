import LeanVerify.Transitions
namespace LeanVerify
def kuka_heavy_precisionSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= kuka_heavy_precisionMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
