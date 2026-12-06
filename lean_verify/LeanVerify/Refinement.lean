import LeanVerify.Correctness
namespace LeanVerify
def chimaera_ghost_shark_relayInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (chimaera_ghost_shark_relayMint chimaera_ghost_shark_relayInit 2 (2 * chimaera_ghost_shark_relayUnitCostWei)).isSome = true := by decide
example : chimaera_ghost_shark_relayMint { chimaera_ghost_shark_relayInit with locked := 2 } 1 chimaera_ghost_shark_relayUnitCostWei = none := by decide
example : chimaera_ghost_shark_relayAcceptOwner chimaera_ghost_shark_relayInit 0 = none := by decide
end LeanVerify
