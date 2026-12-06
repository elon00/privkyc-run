import LeanVerify.Transitions
namespace LeanVerify
def privkyc_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= privkyc_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
