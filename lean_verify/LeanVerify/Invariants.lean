import LeanVerify.Transitions
namespace LeanVerify
def tum_decentralized_did_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= tum_decentralized_did_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
