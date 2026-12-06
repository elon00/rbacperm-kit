-- Grounded in rbacperm-kit (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def rbacperm_kitUnitCostWei : Nat := 100000
def rbacperm_kitMaxCap : Nat := 10000
def rbacperm_kitDecimals : Nat := 18
inductive RbacpermKitErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
