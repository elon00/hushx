import LeanVerify.Transitions
namespace LeanVerify
def hushxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= hushxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
