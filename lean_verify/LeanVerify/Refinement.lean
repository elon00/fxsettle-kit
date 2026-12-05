import LeanVerify.Correctness
namespace LeanVerify
def fxsettle_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (fxsettle_kitMint fxsettle_kitInit 2 (2 * fxsettle_kitUnitCostWei)).isSome = true := by decide
example : fxsettle_kitMint { fxsettle_kitInit with locked := 2 } 1 fxsettle_kitUnitCostWei = none := by decide
example : fxsettle_kitAcceptOwner fxsettle_kitInit 0 = none := by decide
end LeanVerify
