import LeanVerify.Invariants
namespace LeanVerify
theorem spry_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : spryMint st amt val = none := by
  simp [spryMint, hLock]

theorem spry_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * spryUnitCostWei) : spryMint st amt val = none := by
  unfold spryMint
  simp [Nat.not_le_of_lt hUnder]

theorem spry_zero_owner_rejected (st : ContractState) :
    spryAcceptOwner st 0 = none := by
  simp [spryAcceptOwner]
end LeanVerify
