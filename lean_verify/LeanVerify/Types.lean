-- Grounded in hushx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def hushxUnitCostWei : Nat := 1
def hushxMaxCap : Nat := 10000
def hushxDecimals : Nat := 9
inductive HushxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
