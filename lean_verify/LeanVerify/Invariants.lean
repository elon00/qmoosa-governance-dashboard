import LeanVerify.Transitions
namespace LeanVerify
def qmoosa_governance_dashboardSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= qmoosa_governance_dashboardMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
