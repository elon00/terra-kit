import LeanVerify.Invariants
namespace LeanVerify
theorem terra_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : terra_kitMint st amt val = none := by
  simp [terra_kitMint, hLock]

theorem terra_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * terra_kitUnitCostWei) : terra_kitMint st amt val = none := by
  unfold terra_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem terra_kit_zero_owner_rejected (st : ContractState) :
    terra_kitAcceptOwner st 0 = none := by
  simp [terra_kitAcceptOwner]
end LeanVerify
