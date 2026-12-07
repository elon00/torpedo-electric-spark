import LeanVerify.Transitions
namespace LeanVerify
def torpedo_electric_sparkSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= torpedo_electric_sparkMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
