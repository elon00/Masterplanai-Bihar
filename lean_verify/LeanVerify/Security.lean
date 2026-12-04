import LeanVerify.Invariants
namespace LeanVerify
theorem masterplanai_bihar_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : masterplanai_biharMint st amt val = none := by
  simp [masterplanai_biharMint, hLock]

theorem masterplanai_bihar_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * masterplanai_biharUnitCostWei) : masterplanai_biharMint st amt val = none := by
  unfold masterplanai_biharMint
  simp [Nat.not_le_of_lt hUnder]

theorem masterplanai_bihar_zero_owner_rejected (st : ContractState) :
    masterplanai_biharAcceptOwner st 0 = none := by
  simp [masterplanai_biharAcceptOwner]
end LeanVerify
