import LeanVerify.Invariants
namespace LeanVerify
theorem octo_synapse_mesh_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : octo_synapse_meshMint st amt val = none := by
  simp [octo_synapse_meshMint, hLock]

theorem octo_synapse_mesh_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * octo_synapse_meshUnitCostWei) : octo_synapse_meshMint st amt val = none := by
  unfold octo_synapse_meshMint
  simp [Nat.not_le_of_lt hUnder]

theorem octo_synapse_mesh_zero_owner_rejected (st : ContractState) :
    octo_synapse_meshAcceptOwner st 0 = none := by
  simp [octo_synapse_meshAcceptOwner]
end LeanVerify
