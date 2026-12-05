import LeanVerify.Correctness
namespace LeanVerify
def chronos_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (chronos_runMint chronos_runInit 2 (2 * chronos_runUnitCostWei)).isSome = true := by decide
example : chronos_runMint { chronos_runInit with locked := 2 } 1 chronos_runUnitCostWei = none := by decide
example : chronos_runAcceptOwner chronos_runInit 0 = none := by decide
end LeanVerify
