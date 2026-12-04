import LeanVerify.Transitions
namespace LeanVerify
def netxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= netxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
