import LeanVerify.Invariants
namespace LeanVerify
theorem nicolas_christin_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : nicolas_christin_aiMint st amt val = none := by
  simp [nicolas_christin_aiMint, hLock]

theorem nicolas_christin_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * nicolas_christin_aiUnitCostWei) : nicolas_christin_aiMint st amt val = none := by
  unfold nicolas_christin_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem nicolas_christin_ai_zero_owner_rejected (st : ContractState) :
    nicolas_christin_aiAcceptOwner st 0 = none := by
  simp [nicolas_christin_aiAcceptOwner]
end LeanVerify
