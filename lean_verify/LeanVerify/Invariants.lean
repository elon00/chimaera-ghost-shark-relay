import LeanVerify.Transitions
namespace LeanVerify
def chimaera_ghost_shark_relaySupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= chimaera_ghost_shark_relayMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
