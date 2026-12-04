-- Grounded in qmoosa-zk-recursive-protocol (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol, tests/reality_check_harness.py)
namespace LeanVerify
def qmoosa_zk_recursive_protocolUnitCostWei : Nat := 100000
def qmoosa_zk_recursive_protocolMaxCap : Nat := 10000
def qmoosa_zk_recursive_protocolDecimals : Nat := 18
inductive QmoosaZkRecursiveProtocolErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
