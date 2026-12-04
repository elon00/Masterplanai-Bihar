-- Grounded in Masterplanai-Bihar (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol, scripts/rea_inspector.py)
namespace LeanVerify
def masterplanai_biharUnitCostWei : Nat := 100000
def masterplanai_biharMaxCap : Nat := 10000
def masterplanai_biharDecimals : Nat := 18
inductive MasterplanaiBiharErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
