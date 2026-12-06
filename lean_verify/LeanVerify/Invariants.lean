import LeanVerify.Transitions
namespace LeanVerify
def zkhom_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= zkhom_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
