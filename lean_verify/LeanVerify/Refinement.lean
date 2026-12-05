import LeanVerify.Correctness
namespace LeanVerify
def elox_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (elox_runMint elox_runInit 2 (2 * elox_runUnitCostWei)).isSome = true := by decide
example : elox_runMint { elox_runInit with locked := 2 } 1 elox_runUnitCostWei = none := by decide
example : elox_runAcceptOwner elox_runInit 0 = none := by decide
end LeanVerify
