import LeanVerify.Security
namespace LeanVerify
theorem judea_pearl_ai_disburse_conserves_reserve (st st' : ReserveState) (caller amt : Nat)
    (hOk : judea_pearl_aiDisburse st caller amt = some st') :
    st'.reserveLamports + amt = st.reserveLamports := by
  unfold judea_pearl_aiDisburse at hOk
  split at hOk
  · contradiction
  · rename_i hCond
    simp only [Bool.or_eq_true, Bool.not_eq_true', bne_iff_ne, decide_eq_true_eq, not_or] at hCond
    have hLe : amt <= st.reserveLamports := Nat.le_of_not_lt hCond.2
    injection hOk with hEq
    subst hEq
    dsimp only
    omega
end LeanVerify
