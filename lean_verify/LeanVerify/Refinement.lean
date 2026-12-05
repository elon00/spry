import LeanVerify.Correctness
namespace LeanVerify
def spryInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (spryMint spryInit 2 (2 * spryUnitCostWei)).isSome = true := by decide
example : spryMint { spryInit with locked := 2 } 1 spryUnitCostWei = none := by decide
example : spryAcceptOwner spryInit 0 = none := by decide
end LeanVerify
