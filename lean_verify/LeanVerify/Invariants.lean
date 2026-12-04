import LeanVerify.Transitions
namespace LeanVerify
def rtgsclearSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= rtgsclearMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
