-- Grounded in festo-bionic-pneumatic (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def festo_bionic_pneumaticUnitCostWei : Nat := 100000
def festo_bionic_pneumaticMaxCap : Nat := 10000
def festo_bionic_pneumaticDecimals : Nat := 18
inductive FestoBionicPneumaticErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
