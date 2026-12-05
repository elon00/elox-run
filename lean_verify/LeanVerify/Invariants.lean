import LeanVerify.Transitions
namespace LeanVerify
def elox_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= elox_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
