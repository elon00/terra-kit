import LeanVerify.Correctness
namespace LeanVerify
def terra_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (terra_kitMint terra_kitInit 2 (2 * terra_kitUnitCostWei)).isSome = true := by decide
example : terra_kitMint { terra_kitInit with locked := 2 } 1 terra_kitUnitCostWei = none := by decide
example : terra_kitAcceptOwner terra_kitInit 0 = none := by decide
end LeanVerify
