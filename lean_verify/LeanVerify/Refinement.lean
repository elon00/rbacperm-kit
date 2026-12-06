import LeanVerify.Correctness
namespace LeanVerify
def rbacperm_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (rbacperm_kitMint rbacperm_kitInit 2 (2 * rbacperm_kitUnitCostWei)).isSome = true := by decide
example : rbacperm_kitMint { rbacperm_kitInit with locked := 2 } 1 rbacperm_kitUnitCostWei = none := by decide
example : rbacperm_kitAcceptOwner rbacperm_kitInit 0 = none := by decide
end LeanVerify
