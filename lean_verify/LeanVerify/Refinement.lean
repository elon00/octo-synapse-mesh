import LeanVerify.Correctness
namespace LeanVerify
def octo_synapse_meshInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (octo_synapse_meshMint octo_synapse_meshInit 2 (2 * octo_synapse_meshUnitCostWei)).isSome = true := by decide
example : octo_synapse_meshMint { octo_synapse_meshInit with locked := 2 } 1 octo_synapse_meshUnitCostWei = none := by decide
example : octo_synapse_meshAcceptOwner octo_synapse_meshInit 0 = none := by decide
end LeanVerify
