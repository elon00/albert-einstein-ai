import LeanVerify.Invariants
namespace LeanVerify
theorem albert_einstein_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : albert_einstein_aiMint st amt val = none := by
  simp [albert_einstein_aiMint, hLock]

theorem albert_einstein_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * albert_einstein_aiUnitCostWei) : albert_einstein_aiMint st amt val = none := by
  unfold albert_einstein_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem albert_einstein_ai_zero_owner_rejected (st : ContractState) :
    albert_einstein_aiAcceptOwner st 0 = none := by
  simp [albert_einstein_aiAcceptOwner]
end LeanVerify
