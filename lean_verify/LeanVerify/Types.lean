-- Grounded in qmoosa-governance-dashboard (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol, scripts/rea_inspector.py)
namespace LeanVerify
def qmoosa_governance_dashboardUnitCostWei : Nat := 100000
def qmoosa_governance_dashboardMaxCap : Nat := 10000
def qmoosa_governance_dashboardDecimals : Nat := 18
inductive QmoosaGovernanceDashboardErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
