import LeanVerify.Correctness
namespace LeanVerify
def masterplanai_biharInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (masterplanai_biharMint masterplanai_biharInit 2 (2 * masterplanai_biharUnitCostWei)).isSome = true := by decide
example : masterplanai_biharMint { masterplanai_biharInit with locked := 2 } 1 masterplanai_biharUnitCostWei = none := by decide
example : masterplanai_biharAcceptOwner masterplanai_biharInit 0 = none := by decide
end LeanVerify
