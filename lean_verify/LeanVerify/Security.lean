import LeanVerify.Invariants
namespace LeanVerify
theorem fertilizertrack_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : fertilizertrack_aiExecute st n c sig = none := by
  simp [fertilizertrack_aiExecute, hP]

theorem fertilizertrack_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    fertilizertrack_aiExecute st n c false = none := by
  simp [fertilizertrack_aiExecute]

theorem fertilizertrack_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : fertilizertrack_aiExecute st n c sig = none := by
  unfold fertilizertrack_aiExecute
  rw [hSeen]
  simp
end LeanVerify
