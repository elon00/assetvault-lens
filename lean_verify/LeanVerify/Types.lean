-- Grounded in assetvault-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def assetvault_lensUnitCostWei : Nat := 100000
def assetvault_lensMaxCap : Nat := 10000
def assetvault_lensDecimals : Nat := 18
inductive AssetvaultLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
