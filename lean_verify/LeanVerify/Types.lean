-- Grounded in clash (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def clashUnitCostWei : Nat := 1
def clashMaxCap : Nat := 10000
def clashDecimals : Nat := 9
inductive ClashErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
