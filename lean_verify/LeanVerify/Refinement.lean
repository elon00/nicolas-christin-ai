import LeanVerify.Correctness
namespace LeanVerify
def nicolas_christin_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (nicolas_christin_aiMint nicolas_christin_aiInit 2 (2 * nicolas_christin_aiUnitCostWei)).isSome = true := by decide
example : nicolas_christin_aiMint { nicolas_christin_aiInit with locked := 2 } 1 nicolas_christin_aiUnitCostWei = none := by decide
example : nicolas_christin_aiAcceptOwner nicolas_christin_aiInit 0 = none := by decide
end LeanVerify
