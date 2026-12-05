import LeanVerify.Invariants
namespace LeanVerify
theorem privkyc_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : privkyc_runMint st amt val = none := by
  simp [privkyc_runMint, hLock]

theorem privkyc_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * privkyc_runUnitCostWei) : privkyc_runMint st amt val = none := by
  unfold privkyc_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem privkyc_run_zero_owner_rejected (st : ContractState) :
    privkyc_runAcceptOwner st 0 = none := by
  simp [privkyc_runAcceptOwner]
end LeanVerify
