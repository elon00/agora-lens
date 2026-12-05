import LeanVerify.Transitions
namespace LeanVerify
def agora_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= agora_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
