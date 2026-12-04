import LeanVerify.Correctness
namespace LeanVerify
def lienxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (lienxMint lienxInit 2 (2 * lienxUnitCostWei)).isSome = true := by decide
example : lienxMint { lienxInit with locked := 2 } 1 lienxUnitCostWei = none := by decide
example : lienxAcceptOwner lienxInit 0 = none := by decide
end LeanVerify
