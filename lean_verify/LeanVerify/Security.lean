import LeanVerify.Invariants
namespace LeanVerify
theorem elox_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : elox_runMint st amt val = none := by
  simp [elox_runMint, hLock]

theorem elox_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * elox_runUnitCostWei) : elox_runMint st amt val = none := by
  unfold elox_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem elox_run_zero_owner_rejected (st : ContractState) :
    elox_runAcceptOwner st 0 = none := by
  simp [elox_runAcceptOwner]
end LeanVerify
