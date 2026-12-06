-- Grounded in zkhom-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def zkhom_gateUnitCostWei : Nat := 100000
def zkhom_gateMaxCap : Nat := 10000
def zkhom_gateDecimals : Nat := 18
inductive ZkhomGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
