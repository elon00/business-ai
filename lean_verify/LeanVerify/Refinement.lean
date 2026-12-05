import LeanVerify.Correctness
namespace LeanVerify
def business_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (business_aiMint business_aiInit 2 (2 * business_aiUnitCostWei)).isSome = true := by decide
example : business_aiMint { business_aiInit with locked := 2 } 1 business_aiUnitCostWei = none := by decide
example : business_aiAcceptOwner business_aiInit 0 = none := by decide
end LeanVerify
