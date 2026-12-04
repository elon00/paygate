import LeanVerify.Transitions
namespace LeanVerify
def paygateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= paygateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
