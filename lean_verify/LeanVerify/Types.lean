-- Grounded in privkyc-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def privkyc_runUnitCostWei : Nat := 100000
def privkyc_runMaxCap : Nat := 10000
def privkyc_runDecimals : Nat := 18
inductive PrivkycRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
