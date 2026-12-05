import LeanVerify.Transitions
namespace LeanVerify
def curatorx_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= curatorx_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
