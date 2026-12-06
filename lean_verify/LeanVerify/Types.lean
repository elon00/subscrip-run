-- Grounded in subscrip-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def subscrip_runUnitCostWei : Nat := 100000
def subscrip_runMaxCap : Nat := 10000
def subscrip_runDecimals : Nat := 18
inductive SubscripRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
