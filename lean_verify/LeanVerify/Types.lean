-- Grounded in realt (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def realtUnitCostWei : Nat := 1
def realtMaxCap : Nat := 10000
def realtDecimals : Nat := 9
inductive RealtErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
