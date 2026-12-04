import LeanVerify.Invariants
namespace LeanVerify
theorem qmoosa_governance_dashboard_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : qmoosa_governance_dashboardMint st amt val = none := by
  simp [qmoosa_governance_dashboardMint, hLock]

theorem qmoosa_governance_dashboard_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * qmoosa_governance_dashboardUnitCostWei) : qmoosa_governance_dashboardMint st amt val = none := by
  unfold qmoosa_governance_dashboardMint
  simp [Nat.not_le_of_lt hUnder]

theorem qmoosa_governance_dashboard_zero_owner_rejected (st : ContractState) :
    qmoosa_governance_dashboardAcceptOwner st 0 = none := by
  simp [qmoosa_governance_dashboardAcceptOwner]
end LeanVerify
