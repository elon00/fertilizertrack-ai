import LeanVerify.Transitions
namespace LeanVerify
def fertilizertrack_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= fertilizertrack_aiQuotaCap
end LeanVerify
