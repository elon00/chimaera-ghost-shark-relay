-- Grounded in chimaera-ghost-shark-relay (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def chimaera_ghost_shark_relayUnitCostWei : Nat := 100000
def chimaera_ghost_shark_relayMaxCap : Nat := 10000
def chimaera_ghost_shark_relayDecimals : Nat := 18
inductive ChimaeraGhostSharkRelayErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
