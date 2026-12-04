import LeanVerify.Correctness
namespace LeanVerify
def growxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (growxMint growxInit 2 (2 * growxUnitCostWei)).isSome = true := by decide
example : growxMint { growxInit with locked := 2 } 1 growxUnitCostWei = none := by decide
example : growxAcceptOwner growxInit 0 = none := by decide
end LeanVerify
