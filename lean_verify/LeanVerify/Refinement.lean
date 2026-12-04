import LeanVerify.Correctness
namespace LeanVerify
def spanInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (spanMint spanInit 2 (2 * spanUnitCostWei)).isSome = true := by decide
example : spanMint { spanInit with locked := 2 } 1 spanUnitCostWei = none := by decide
example : spanAcceptOwner spanInit 0 = none := by decide
end LeanVerify
