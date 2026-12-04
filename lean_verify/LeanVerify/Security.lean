import LeanVerify.Invariants
namespace LeanVerify
theorem span_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : spanMint st amt val = none := by
  simp [spanMint, hLock]

theorem span_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * spanUnitCostWei) : spanMint st amt val = none := by
  unfold spanMint
  simp [Nat.not_le_of_lt hUnder]

theorem span_zero_owner_rejected (st : ContractState) :
    spanAcceptOwner st 0 = none := by
  simp [spanAcceptOwner]
end LeanVerify
