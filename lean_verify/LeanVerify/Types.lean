-- Grounded in curatorx-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def curatorx_gateUnitCostWei : Nat := 100000
def curatorx_gateMaxCap : Nat := 10000
def curatorx_gateDecimals : Nat := 18
inductive CuratorxGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
