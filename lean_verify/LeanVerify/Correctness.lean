import LeanVerify.Security
namespace LeanVerify
theorem chimaera_ghost_shark_relay_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : chimaera_ghost_shark_relayMint st amt val = some st') :
    st'.totalSupply <= chimaera_ghost_shark_relayMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold chimaera_ghost_shark_relayMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem chimaera_ghost_shark_relay_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : chimaera_ghost_shark_relayMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold chimaera_ghost_shark_relayMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
