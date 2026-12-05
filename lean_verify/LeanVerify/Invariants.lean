import LeanVerify.Transitions
namespace LeanVerify
def ipfsx_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= ipfsx_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
