-- Grounded in tapx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def tapxUnitCostWei : Nat := 1
def tapxMaxCap : Nat := 10000
def tapxDecimals : Nat := 9
inductive TapxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
