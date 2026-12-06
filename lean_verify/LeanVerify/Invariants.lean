import LeanVerify.Transitions
namespace LeanVerify
def poland_sovereign_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= poland_sovereign_aiQuotaCap
end LeanVerify
