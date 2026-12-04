-- Grounded in junta (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def juntaUnitCostWei : Nat := 1
def juntaMaxCap : Nat := 10000
def juntaDecimals : Nat := 9
inductive JuntaErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
