import LeanVerify.Transitions
namespace LeanVerify
def terra_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= terra_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
