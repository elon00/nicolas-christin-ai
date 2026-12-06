-- Grounded in nicolas-christin-ai (contracts/LaunchpadToken.sol, src/main.rs, scripts/rea_inspector.py, scripts/rsi_engine.py)
namespace LeanVerify
def nicolas_christin_aiUnitCostWei : Nat := 1
def nicolas_christin_aiMaxCap : Nat := 10000
def nicolas_christin_aiDecimals : Nat := 9
inductive NicolasChristinAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
