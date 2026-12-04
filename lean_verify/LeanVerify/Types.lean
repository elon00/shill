-- Grounded in shill (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def shillUnitCostWei : Nat := 1
def shillMaxCap : Nat := 10000
def shillDecimals : Nat := 9
inductive ShillErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
