-- Grounded in growx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def growxUnitCostWei : Nat := 1
def growxMaxCap : Nat := 10000
def growxDecimals : Nat := 9
inductive GrowxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
