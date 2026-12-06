-- Grounded in tum-decentralized-did-ai (contracts/TUMDIDProtocol.sol, src/main.rs, scripts/rea_inspector.py, scripts/rsi_engine.py)
namespace LeanVerify
def tum_decentralized_did_aiUnitCostWei : Nat := 100000
def tum_decentralized_did_aiMaxCap : Nat := 10000
def tum_decentralized_did_aiDecimals : Nat := 9
inductive TumDecentralizedDidAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
