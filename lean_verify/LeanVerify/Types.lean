-- Grounded in agora-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def agora_lensUnitCostWei : Nat := 100000
def agora_lensMaxCap : Nat := 10000
def agora_lensDecimals : Nat := 18
inductive AgoraLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
