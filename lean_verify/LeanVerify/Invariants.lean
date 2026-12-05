import LeanVerify.Transitions
namespace LeanVerify
def nicolas_christin_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= nicolas_christin_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
