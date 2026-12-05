import LeanVerify.Transitions
namespace LeanVerify
def voxelxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= voxelxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
