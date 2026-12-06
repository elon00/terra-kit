-- Grounded in terra-kit (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def terra_kitUnitCostWei : Nat := 100000
def terra_kitMaxCap : Nat := 10000
def terra_kitDecimals : Nat := 18
inductive TerraKitErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
