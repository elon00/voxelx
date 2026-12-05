-- Grounded in voxelx (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def voxelxUnitCostWei : Nat := 100000
def voxelxMaxCap : Nat := 10000
def voxelxDecimals : Nat := 18
inductive VoxelxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
