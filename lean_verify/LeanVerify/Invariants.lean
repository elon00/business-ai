import LeanVerify.Transitions
namespace LeanVerify
def business_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= business_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
