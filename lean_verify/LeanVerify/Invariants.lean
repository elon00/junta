import LeanVerify.Transitions
namespace LeanVerify
def juntaSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= juntaMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
