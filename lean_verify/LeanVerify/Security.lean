import LeanVerify.Invariants
namespace LeanVerify
theorem chimaera_ghost_shark_relay_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : chimaera_ghost_shark_relayMint st amt val = none := by
  simp [chimaera_ghost_shark_relayMint, hLock]

theorem chimaera_ghost_shark_relay_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * chimaera_ghost_shark_relayUnitCostWei) : chimaera_ghost_shark_relayMint st amt val = none := by
  unfold chimaera_ghost_shark_relayMint
  simp [Nat.not_le_of_lt hUnder]

theorem chimaera_ghost_shark_relay_zero_owner_rejected (st : ContractState) :
    chimaera_ghost_shark_relayAcceptOwner st 0 = none := by
  simp [chimaera_ghost_shark_relayAcceptOwner]
end LeanVerify
