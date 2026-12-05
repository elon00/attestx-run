import LeanVerify.Transitions
namespace LeanVerify
def attestx_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= attestx_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
