-- Grounded in elox-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def elox_runUnitCostWei : Nat := 100000
def elox_runMaxCap : Nat := 10000
def elox_runDecimals : Nat := 18
inductive EloxRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
