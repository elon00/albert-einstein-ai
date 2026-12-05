-- Grounded in albert-einstein-ai (contracts/LaunchpadToken.sol, src/main.rs, scripts/rea_inspector.py, scripts/rsi_engine.py)
namespace LeanVerify
def albert_einstein_aiUnitCostWei : Nat := 1
def albert_einstein_aiMaxCap : Nat := 10000
def albert_einstein_aiDecimals : Nat := 9
inductive AlbertEinsteinAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
