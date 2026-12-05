import LeanVerify.Transitions
namespace LeanVerify
def diffpriv_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= diffpriv_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
