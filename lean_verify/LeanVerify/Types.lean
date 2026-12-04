-- Grounded in rtgsclear (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def rtgsclearUnitCostWei : Nat := 100000
def rtgsclearMaxCap : Nat := 10000
def rtgsclearDecimals : Nat := 18
inductive RtgsclearErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
