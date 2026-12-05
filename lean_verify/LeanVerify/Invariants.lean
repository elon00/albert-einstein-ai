import LeanVerify.Transitions
namespace LeanVerify
def albert_einstein_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= albert_einstein_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
