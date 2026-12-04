import LeanVerify.Transitions
namespace LeanVerify
def filterSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= filterMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
