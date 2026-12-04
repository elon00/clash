import LeanVerify.Invariants
namespace LeanVerify
theorem clash_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : clashMint st amt val = none := by
  simp [clashMint, hLock]

theorem clash_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * clashUnitCostWei) : clashMint st amt val = none := by
  unfold clashMint
  simp [Nat.not_le_of_lt hUnder]

theorem clash_zero_owner_rejected (st : ContractState) :
    clashAcceptOwner st 0 = none := by
  simp [clashAcceptOwner]
end LeanVerify
