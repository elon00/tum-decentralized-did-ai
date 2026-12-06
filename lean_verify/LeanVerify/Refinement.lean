import LeanVerify.Correctness
namespace LeanVerify
def tum_decentralized_did_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (tum_decentralized_did_aiMint tum_decentralized_did_aiInit 2 (2 * tum_decentralized_did_aiUnitCostWei)).isSome = true := by decide
example : tum_decentralized_did_aiMint { tum_decentralized_did_aiInit with locked := 2 } 1 tum_decentralized_did_aiUnitCostWei = none := by decide
example : tum_decentralized_did_aiAcceptOwner tum_decentralized_did_aiInit 0 = none := by decide
end LeanVerify
