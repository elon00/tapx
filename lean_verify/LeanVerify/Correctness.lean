import LeanVerify.Security
namespace LeanVerify
theorem tapx_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : tapxMint st amt val = some st') :
    st'.totalSupply <= tapxMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold tapxMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem tapx_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : tapxMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold tapxMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
