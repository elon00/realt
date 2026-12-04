import LeanVerify.Invariants
namespace LeanVerify
theorem realt_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : realtMint st amt val = none := by
  simp [realtMint, hLock]

theorem realt_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * realtUnitCostWei) : realtMint st amt val = none := by
  unfold realtMint
  simp [Nat.not_le_of_lt hUnder]

theorem realt_zero_owner_rejected (st : ContractState) :
    realtAcceptOwner st 0 = none := by
  simp [realtAcceptOwner]
end LeanVerify
