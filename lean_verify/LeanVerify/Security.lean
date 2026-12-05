import LeanVerify.Invariants
namespace LeanVerify
theorem tapx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : tapxMint st amt val = none := by
  simp [tapxMint, hLock]

theorem tapx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * tapxUnitCostWei) : tapxMint st amt val = none := by
  unfold tapxMint
  simp [Nat.not_le_of_lt hUnder]

theorem tapx_zero_owner_rejected (st : ContractState) :
    tapxAcceptOwner st 0 = none := by
  simp [tapxAcceptOwner]
end LeanVerify
