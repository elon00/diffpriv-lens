import LeanVerify.Correctness
namespace LeanVerify
def diffpriv_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (diffpriv_lensMint diffpriv_lensInit 2 (2 * diffpriv_lensUnitCostWei)).isSome = true := by decide
example : diffpriv_lensMint { diffpriv_lensInit with locked := 2 } 1 diffpriv_lensUnitCostWei = none := by decide
example : diffpriv_lensAcceptOwner diffpriv_lensInit 0 = none := by decide
end LeanVerify
