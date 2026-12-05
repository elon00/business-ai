-- Grounded in business-ai (contracts/LaunchpadToken.sol, src/main.rs, scripts/rea_inspector.py, scripts/rsi_engine.py)
namespace LeanVerify
def business_aiUnitCostWei : Nat := 1
def business_aiMaxCap : Nat := 10000
def business_aiDecimals : Nat := 9
inductive BusinessAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
