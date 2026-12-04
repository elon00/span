-- Grounded in span (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def spanUnitCostWei : Nat := 1
def spanMaxCap : Nat := 10000
def spanDecimals : Nat := 9
inductive SpanErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
