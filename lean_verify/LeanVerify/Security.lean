import LeanVerify.Invariants
namespace LeanVerify
theorem fxsettle_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : fxsettle_kitMint st amt val = none := by
  simp [fxsettle_kitMint, hLock]

theorem fxsettle_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * fxsettle_kitUnitCostWei) : fxsettle_kitMint st amt val = none := by
  unfold fxsettle_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem fxsettle_kit_zero_owner_rejected (st : ContractState) :
    fxsettle_kitAcceptOwner st 0 = none := by
  simp [fxsettle_kitAcceptOwner]
end LeanVerify
