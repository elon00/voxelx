import LeanVerify.Invariants
namespace LeanVerify
theorem voxelx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : voxelxMint st amt val = none := by
  simp [voxelxMint, hLock]

theorem voxelx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * voxelxUnitCostWei) : voxelxMint st amt val = none := by
  unfold voxelxMint
  simp [Nat.not_le_of_lt hUnder]

theorem voxelx_zero_owner_rejected (st : ContractState) :
    voxelxAcceptOwner st 0 = none := by
  simp [voxelxAcceptOwner]
end LeanVerify
