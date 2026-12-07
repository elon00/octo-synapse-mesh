import LeanVerify.Transitions
namespace LeanVerify
def octo_synapse_meshSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= octo_synapse_meshMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
