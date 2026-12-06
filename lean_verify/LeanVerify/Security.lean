import LeanVerify.Invariants
namespace LeanVerify
theorem rbacperm_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : rbacperm_kitMint st amt val = none := by
  simp [rbacperm_kitMint, hLock]

theorem rbacperm_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * rbacperm_kitUnitCostWei) : rbacperm_kitMint st amt val = none := by
  unfold rbacperm_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem rbacperm_kit_zero_owner_rejected (st : ContractState) :
    rbacperm_kitAcceptOwner st 0 = none := by
  simp [rbacperm_kitAcceptOwner]
end LeanVerify
