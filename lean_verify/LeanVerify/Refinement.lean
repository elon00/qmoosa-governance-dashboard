import LeanVerify.Correctness
namespace LeanVerify
def qmoosa_governance_dashboardInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (qmoosa_governance_dashboardMint qmoosa_governance_dashboardInit 2 (2 * qmoosa_governance_dashboardUnitCostWei)).isSome = true := by decide
example : qmoosa_governance_dashboardMint { qmoosa_governance_dashboardInit with locked := 2 } 1 qmoosa_governance_dashboardUnitCostWei = none := by decide
example : qmoosa_governance_dashboardAcceptOwner qmoosa_governance_dashboardInit 0 = none := by decide
end LeanVerify
