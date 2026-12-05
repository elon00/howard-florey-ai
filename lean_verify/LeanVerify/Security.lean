import LeanVerify.Invariants
namespace LeanVerify
theorem howard_florey_ai_curve_price_nonzero (supply : Nat) :
    howard_florey_aiCurvePrice supply > 0 := by
  unfold howard_florey_aiCurvePrice howard_florey_aiInitialPrice
  omega

theorem howard_florey_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : howard_florey_aiDisburse st caller amt = none := by
  simp [howard_florey_aiDisburse, hAuth]

theorem howard_florey_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : howard_florey_aiDisburse st caller amt = none := by
  unfold howard_florey_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
