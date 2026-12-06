import LeanVerify.Invariants
namespace LeanVerify
theorem stephen_jay_gould_ai_curve_price_nonzero (supply : Nat) :
    stephen_jay_gould_aiCurvePrice supply > 0 := by
  unfold stephen_jay_gould_aiCurvePrice stephen_jay_gould_aiInitialPrice
  omega

theorem stephen_jay_gould_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : stephen_jay_gould_aiDisburse st caller amt = none := by
  simp [stephen_jay_gould_aiDisburse, hAuth]

theorem stephen_jay_gould_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : stephen_jay_gould_aiDisburse st caller amt = none := by
  unfold stephen_jay_gould_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
