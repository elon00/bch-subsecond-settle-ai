-- Grounded in bch-subsecond-settle-ai (contracts/BCHFASTProtocol.sol, src/main.rs, scripts/rea_inspector.py, scripts/rsi_engine.py)
namespace LeanVerify
def bch_subsecond_settle_aiUnitCostWei : Nat := 100000
def bch_subsecond_settle_aiMaxCap : Nat := 10000
def bch_subsecond_settle_aiDecimals : Nat := 9
inductive BchSubsecondSettleAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
