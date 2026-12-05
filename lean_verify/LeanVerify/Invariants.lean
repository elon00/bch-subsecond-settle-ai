import LeanVerify.Transitions
namespace LeanVerify
def bch_subsecond_settle_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= bch_subsecond_settle_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
