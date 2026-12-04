import LeanVerify.Invariants
namespace LeanVerify
theorem shill_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : shillMint st amt val = none := by
  simp [shillMint, hLock]

theorem shill_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * shillUnitCostWei) : shillMint st amt val = none := by
  unfold shillMint
  simp [Nat.not_le_of_lt hUnder]

theorem shill_zero_owner_rejected (st : ContractState) :
    shillAcceptOwner st 0 = none := by
  simp [shillAcceptOwner]
end LeanVerify
