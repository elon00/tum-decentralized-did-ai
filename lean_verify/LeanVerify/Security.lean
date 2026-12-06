import LeanVerify.Invariants
namespace LeanVerify
theorem tum_decentralized_did_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : tum_decentralized_did_aiMint st amt val = none := by
  simp [tum_decentralized_did_aiMint, hLock]

theorem tum_decentralized_did_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * tum_decentralized_did_aiUnitCostWei) : tum_decentralized_did_aiMint st amt val = none := by
  unfold tum_decentralized_did_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem tum_decentralized_did_ai_zero_owner_rejected (st : ContractState) :
    tum_decentralized_did_aiAcceptOwner st 0 = none := by
  simp [tum_decentralized_did_aiAcceptOwner]
end LeanVerify
