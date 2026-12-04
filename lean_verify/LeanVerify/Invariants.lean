import LeanVerify.Transitions
namespace LeanVerify
def sprySupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= spryMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
