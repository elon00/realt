import LeanVerify.Security
namespace LeanVerify
theorem realt_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : realtMint st amt val = some st') :
    st'.totalSupply <= realtMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold realtMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem realt_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : realtMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold realtMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
