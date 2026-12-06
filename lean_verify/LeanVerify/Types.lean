-- Grounded in octo-synapse-mesh (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def octo_synapse_meshUnitCostWei : Nat := 100000
def octo_synapse_meshMaxCap : Nat := 10000
def octo_synapse_meshDecimals : Nat := 18
inductive OctoSynapseMeshErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
