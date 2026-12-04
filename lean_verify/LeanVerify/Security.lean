import LeanVerify.Invariants
namespace LeanVerify
theorem lienx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : lienxMint st amt val = none := by
  simp [lienxMint, hLock]

theorem lienx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * lienxUnitCostWei) : lienxMint st amt val = none := by
  unfold lienxMint
  simp [Nat.not_le_of_lt hUnder]

theorem lienx_zero_owner_rejected (st : ContractState) :
    lienxAcceptOwner st 0 = none := by
  simp [lienxAcceptOwner]
end LeanVerify
