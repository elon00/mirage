import LeanVerify.Transitions
namespace LeanVerify
def mirageSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= mirageMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
