import LeanVerify.Transitions
namespace LeanVerify
def festo_bionic_pneumaticSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= festo_bionic_pneumaticMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
