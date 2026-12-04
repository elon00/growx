import LeanVerify.Transitions
namespace LeanVerify
def growxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= growxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
