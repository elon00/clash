import LeanVerify.Transitions
namespace LeanVerify
def clashSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= clashMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
