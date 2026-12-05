import LeanVerify.Transitions
namespace LeanVerify
def chronos_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= chronos_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
