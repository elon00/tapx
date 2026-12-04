import LeanVerify.Transitions
namespace LeanVerify
def tapxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= tapxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
