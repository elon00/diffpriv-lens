import LeanVerify.Invariants
namespace LeanVerify
theorem diffpriv_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : diffpriv_lensMint st amt val = none := by
  simp [diffpriv_lensMint, hLock]

theorem diffpriv_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * diffpriv_lensUnitCostWei) : diffpriv_lensMint st amt val = none := by
  unfold diffpriv_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem diffpriv_lens_zero_owner_rejected (st : ContractState) :
    diffpriv_lensAcceptOwner st 0 = none := by
  simp [diffpriv_lensAcceptOwner]
end LeanVerify
