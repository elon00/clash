import LeanVerify.Correctness
namespace LeanVerify
def clashInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (clashMint clashInit 2 (2 * clashUnitCostWei)).isSome = true := by decide
example : clashMint { clashInit with locked := 2 } 1 clashUnitCostWei = none := by decide
example : clashAcceptOwner clashInit 0 = none := by decide
end LeanVerify
