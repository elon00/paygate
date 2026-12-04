-- Grounded in paygate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def paygateUnitCostWei : Nat := 100000
def paygateMaxCap : Nat := 10000
def paygateDecimals : Nat := 18
inductive PaygateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
