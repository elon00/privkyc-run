import LeanVerify.Correctness
namespace LeanVerify
def privkyc_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (privkyc_runMint privkyc_runInit 2 (2 * privkyc_runUnitCostWei)).isSome = true := by decide
example : privkyc_runMint { privkyc_runInit with locked := 2 } 1 privkyc_runUnitCostWei = none := by decide
example : privkyc_runAcceptOwner privkyc_runInit 0 = none := by decide
end LeanVerify
