import LeanVerify.Invariants
namespace LeanVerify
theorem assetvault_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : assetvault_lensMint st amt val = none := by
  simp [assetvault_lensMint, hLock]

theorem assetvault_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * assetvault_lensUnitCostWei) : assetvault_lensMint st amt val = none := by
  unfold assetvault_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem assetvault_lens_zero_owner_rejected (st : ContractState) :
    assetvault_lensAcceptOwner st 0 = none := by
  simp [assetvault_lensAcceptOwner]
end LeanVerify
