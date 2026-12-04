import LeanVerify.Correctness
namespace LeanVerify
def hushxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (hushxMint hushxInit 2 (2 * hushxUnitCostWei)).isSome = true := by decide
example : hushxMint { hushxInit with locked := 2 } 1 hushxUnitCostWei = none := by decide
example : hushxAcceptOwner hushxInit 0 = none := by decide
end LeanVerify
