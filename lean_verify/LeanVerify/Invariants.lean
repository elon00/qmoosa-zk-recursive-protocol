import LeanVerify.Transitions
namespace LeanVerify
def qmoosa_zk_recursive_protocolSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= qmoosa_zk_recursive_protocolMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
