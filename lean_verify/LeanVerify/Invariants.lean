import LeanVerify.Transitions
namespace LeanVerify
def fxsettle_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= fxsettle_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
