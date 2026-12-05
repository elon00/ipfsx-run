import LeanVerify.Invariants
namespace LeanVerify
theorem ipfsx_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : ipfsx_runMint st amt val = none := by
  simp [ipfsx_runMint, hLock]

theorem ipfsx_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * ipfsx_runUnitCostWei) : ipfsx_runMint st amt val = none := by
  unfold ipfsx_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem ipfsx_run_zero_owner_rejected (st : ContractState) :
    ipfsx_runAcceptOwner st 0 = none := by
  simp [ipfsx_runAcceptOwner]
end LeanVerify
