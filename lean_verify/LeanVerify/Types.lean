-- Grounded in lienx (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def lienxUnitCostWei : Nat := 100000
def lienxMaxCap : Nat := 10000
def lienxDecimals : Nat := 18
inductive LienxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
