import LeanVerify.Security
namespace LeanVerify
theorem octo_synapse_mesh_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : octo_synapse_meshMint st amt val = some st') :
    st'.totalSupply <= octo_synapse_meshMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold octo_synapse_meshMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem octo_synapse_mesh_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : octo_synapse_meshMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold octo_synapse_meshMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
