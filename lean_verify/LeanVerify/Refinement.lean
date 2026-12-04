import LeanVerify.Correctness
namespace LeanVerify
def filterInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (filterMint filterInit 2 (2 * filterUnitCostWei)).isSome = true := by decide
example : filterMint { filterInit with locked := 2 } 1 filterUnitCostWei = none := by decide
example : filterAcceptOwner filterInit 0 = none := by decide
end LeanVerify
