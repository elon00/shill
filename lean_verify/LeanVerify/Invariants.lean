import LeanVerify.Transitions
namespace LeanVerify
def shillSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= shillMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
