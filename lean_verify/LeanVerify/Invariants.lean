import LeanVerify.Transitions
namespace LeanVerify
def masterplanai_biharSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= masterplanai_biharMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
