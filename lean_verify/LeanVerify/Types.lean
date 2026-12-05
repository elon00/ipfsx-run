-- Grounded in ipfsx-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def ipfsx_runUnitCostWei : Nat := 100000
def ipfsx_runMaxCap : Nat := 10000
def ipfsx_runDecimals : Nat := 18
inductive IpfsxRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
