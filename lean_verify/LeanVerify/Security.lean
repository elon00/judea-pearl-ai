import LeanVerify.Invariants
namespace LeanVerify
theorem judea_pearl_ai_curve_price_nonzero (supply : Nat) :
    judea_pearl_aiCurvePrice supply > 0 := by
  unfold judea_pearl_aiCurvePrice judea_pearl_aiInitialPrice
  omega

theorem judea_pearl_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : judea_pearl_aiDisburse st caller amt = none := by
  simp [judea_pearl_aiDisburse, hAuth]

theorem judea_pearl_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : judea_pearl_aiDisburse st caller amt = none := by
  unfold judea_pearl_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
