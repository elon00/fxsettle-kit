-- Grounded in fxsettle-kit (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def fxsettle_kitUnitCostWei : Nat := 100000
def fxsettle_kitMaxCap : Nat := 10000
def fxsettle_kitDecimals : Nat := 18
inductive FxsettleKitErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
