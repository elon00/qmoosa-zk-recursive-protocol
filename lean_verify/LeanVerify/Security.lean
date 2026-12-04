import LeanVerify.Invariants
namespace LeanVerify
theorem qmoosa_zk_recursive_protocol_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : qmoosa_zk_recursive_protocolMint st amt val = none := by
  simp [qmoosa_zk_recursive_protocolMint, hLock]

theorem qmoosa_zk_recursive_protocol_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * qmoosa_zk_recursive_protocolUnitCostWei) : qmoosa_zk_recursive_protocolMint st amt val = none := by
  unfold qmoosa_zk_recursive_protocolMint
  simp [Nat.not_le_of_lt hUnder]

theorem qmoosa_zk_recursive_protocol_zero_owner_rejected (st : ContractState) :
    qmoosa_zk_recursive_protocolAcceptOwner st 0 = none := by
  simp [qmoosa_zk_recursive_protocolAcceptOwner]
end LeanVerify
