-- Grounded in chronos-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def chronos_runUnitCostWei : Nat := 100000
def chronos_runMaxCap : Nat := 10000
def chronos_runDecimals : Nat := 18
inductive ChronosRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
