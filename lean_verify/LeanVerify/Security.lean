import LeanVerify.Invariants
namespace LeanVerify
theorem growx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : growxMint st amt val = none := by
  simp [growxMint, hLock]

theorem growx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * growxUnitCostWei) : growxMint st amt val = none := by
  unfold growxMint
  simp [Nat.not_le_of_lt hUnder]

theorem growx_zero_owner_rejected (st : ContractState) :
    growxAcceptOwner st 0 = none := by
  simp [growxAcceptOwner]
end LeanVerify
