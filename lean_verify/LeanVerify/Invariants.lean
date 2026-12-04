import LeanVerify.Transitions
namespace LeanVerify
def spanSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= spanMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
