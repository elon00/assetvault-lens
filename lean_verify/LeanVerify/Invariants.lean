import LeanVerify.Transitions
namespace LeanVerify
def assetvault_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= assetvault_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
