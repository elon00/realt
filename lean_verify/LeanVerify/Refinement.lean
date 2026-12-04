import LeanVerify.Correctness
namespace LeanVerify
def realtInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (realtMint realtInit 2 (2 * realtUnitCostWei)).isSome = true := by decide
example : realtMint { realtInit with locked := 2 } 1 realtUnitCostWei = none := by decide
example : realtAcceptOwner realtInit 0 = none := by decide
end LeanVerify
