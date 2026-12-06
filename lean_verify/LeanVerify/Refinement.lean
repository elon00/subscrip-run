import LeanVerify.Correctness
namespace LeanVerify
def subscrip_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (subscrip_runMint subscrip_runInit 2 (2 * subscrip_runUnitCostWei)).isSome = true := by decide
example : subscrip_runMint { subscrip_runInit with locked := 2 } 1 subscrip_runUnitCostWei = none := by decide
example : subscrip_runAcceptOwner subscrip_runInit 0 = none := by decide
end LeanVerify
