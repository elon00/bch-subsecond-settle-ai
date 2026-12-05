import LeanVerify.Invariants
namespace LeanVerify
theorem bch_subsecond_settle_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : bch_subsecond_settle_aiMint st amt val = none := by
  simp [bch_subsecond_settle_aiMint, hLock]

theorem bch_subsecond_settle_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * bch_subsecond_settle_aiUnitCostWei) : bch_subsecond_settle_aiMint st amt val = none := by
  unfold bch_subsecond_settle_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem bch_subsecond_settle_ai_zero_owner_rejected (st : ContractState) :
    bch_subsecond_settle_aiAcceptOwner st 0 = none := by
  simp [bch_subsecond_settle_aiAcceptOwner]
end LeanVerify
