import LeanVerify.Correctness
namespace LeanVerify
def bch_subsecond_settle_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (bch_subsecond_settle_aiMint bch_subsecond_settle_aiInit 2 (2 * bch_subsecond_settle_aiUnitCostWei)).isSome = true := by decide
example : bch_subsecond_settle_aiMint { bch_subsecond_settle_aiInit with locked := 2 } 1 bch_subsecond_settle_aiUnitCostWei = none := by decide
example : bch_subsecond_settle_aiAcceptOwner bch_subsecond_settle_aiInit 0 = none := by decide
end LeanVerify
