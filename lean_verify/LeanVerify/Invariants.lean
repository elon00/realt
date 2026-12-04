import LeanVerify.Transitions
namespace LeanVerify
def realtSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= realtMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
