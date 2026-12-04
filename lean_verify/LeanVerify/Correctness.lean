import LeanVerify.Security
namespace LeanVerify
theorem junta_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : juntaMint st amt val = some st') :
    st'.totalSupply <= juntaMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold juntaMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem junta_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : juntaMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold juntaMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
