-- Grounded in mirage (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def mirageUnitCostWei : Nat := 100000
def mirageMaxCap : Nat := 10000
def mirageDecimals : Nat := 18
inductive MirageErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
