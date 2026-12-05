import LeanVerify.Invariants
namespace LeanVerify
theorem business_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : business_aiMint st amt val = none := by
  simp [business_aiMint, hLock]

theorem business_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * business_aiUnitCostWei) : business_aiMint st amt val = none := by
  unfold business_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem business_ai_zero_owner_rejected (st : ContractState) :
    business_aiAcceptOwner st 0 = none := by
  simp [business_aiAcceptOwner]
end LeanVerify
