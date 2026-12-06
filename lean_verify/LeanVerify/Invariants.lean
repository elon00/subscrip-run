import LeanVerify.Transitions
namespace LeanVerify
def subscrip_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= subscrip_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
