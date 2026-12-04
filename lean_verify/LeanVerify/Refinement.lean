import LeanVerify.Correctness
namespace LeanVerify
def mirageInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (mirageMint mirageInit 2 (2 * mirageUnitCostWei)).isSome = true := by decide
example : mirageMint { mirageInit with locked := 2 } 1 mirageUnitCostWei = none := by decide
example : mirageAcceptOwner mirageInit 0 = none := by decide
end LeanVerify
