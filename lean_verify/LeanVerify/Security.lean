import LeanVerify.Invariants
namespace LeanVerify
theorem filter_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : filterMint st amt val = none := by
  simp [filterMint, hLock]

theorem filter_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * filterUnitCostWei) : filterMint st amt val = none := by
  unfold filterMint
  simp [Nat.not_le_of_lt hUnder]

theorem filter_zero_owner_rejected (st : ContractState) :
    filterAcceptOwner st 0 = none := by
  simp [filterAcceptOwner]
end LeanVerify
