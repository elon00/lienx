import LeanVerify.Transitions
namespace LeanVerify
def lienxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= lienxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
