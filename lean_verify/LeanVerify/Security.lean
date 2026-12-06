import LeanVerify.Invariants
namespace LeanVerify
theorem poland_sovereign_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : poland_sovereign_aiExecute st n c sig = none := by
  simp [poland_sovereign_aiExecute, hP]

theorem poland_sovereign_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    poland_sovereign_aiExecute st n c false = none := by
  simp [poland_sovereign_aiExecute]

theorem poland_sovereign_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : poland_sovereign_aiExecute st n c sig = none := by
  unfold poland_sovereign_aiExecute
  rw [hSeen]
  simp
end LeanVerify
