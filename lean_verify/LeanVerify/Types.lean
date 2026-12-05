-- Grounded in diffpriv-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def diffpriv_lensUnitCostWei : Nat := 100000
def diffpriv_lensMaxCap : Nat := 10000
def diffpriv_lensDecimals : Nat := 18
inductive DiffprivLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
