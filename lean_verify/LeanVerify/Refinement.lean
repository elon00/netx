import LeanVerify.Correctness
namespace LeanVerify
def netxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (netxMint netxInit 2 (2 * netxUnitCostWei)).isSome = true := by decide
example : netxMint { netxInit with locked := 2 } 1 netxUnitCostWei = none := by decide
example : netxAcceptOwner netxInit 0 = none := by decide
end LeanVerify
