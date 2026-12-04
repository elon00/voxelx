import LeanVerify.Correctness
namespace LeanVerify
def voxelxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (voxelxMint voxelxInit 2 (2 * voxelxUnitCostWei)).isSome = true := by decide
example : voxelxMint { voxelxInit with locked := 2 } 1 voxelxUnitCostWei = none := by decide
example : voxelxAcceptOwner voxelxInit 0 = none := by decide
end LeanVerify
