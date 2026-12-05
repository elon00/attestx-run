import LeanVerify.Correctness
namespace LeanVerify
def attestx_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (attestx_runMint attestx_runInit 2 (2 * attestx_runUnitCostWei)).isSome = true := by decide
example : attestx_runMint { attestx_runInit with locked := 2 } 1 attestx_runUnitCostWei = none := by decide
example : attestx_runAcceptOwner attestx_runInit 0 = none := by decide
end LeanVerify
