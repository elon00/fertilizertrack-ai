-- Grounded in fertilizertrack-ai (src/lib.rs, scripts/rea_inspector.py, scripts/rsi_engine.py, services/__init__.py)
namespace LeanVerify
def fertilizertrack_aiQuotaCap : Nat := 10000
def fertilizertrack_aiEpochUnit : Nat := 100000
inductive FertilizertrackAiStatus where
  | verified | missingSignature | replayRejected | quotaExceeded
  deriving Repr, DecidableEq
end LeanVerify
