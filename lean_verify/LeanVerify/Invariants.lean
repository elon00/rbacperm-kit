import LeanVerify.Transitions
namespace LeanVerify
def rbacperm_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= rbacperm_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
