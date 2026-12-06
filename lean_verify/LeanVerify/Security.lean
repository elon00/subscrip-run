import LeanVerify.Invariants
namespace LeanVerify
theorem subscrip_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : subscrip_runMint st amt val = none := by
  simp [subscrip_runMint, hLock]

theorem subscrip_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * subscrip_runUnitCostWei) : subscrip_runMint st amt val = none := by
  unfold subscrip_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem subscrip_run_zero_owner_rejected (st : ContractState) :
    subscrip_runAcceptOwner st 0 = none := by
  simp [subscrip_runAcceptOwner]
end LeanVerify
