import LeanVerify.Security
namespace LeanVerify
theorem masterplanai_bihar_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : masterplanai_biharMint st amt val = some st') :
    st'.totalSupply <= masterplanai_biharMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold masterplanai_biharMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem masterplanai_bihar_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : masterplanai_biharMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold masterplanai_biharMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
