import LeanVerify.Invariants
namespace LeanVerify
theorem wolfgang_pauli_ai_curve_price_nonzero (supply : Nat) :
    wolfgang_pauli_aiCurvePrice supply > 0 := by
  unfold wolfgang_pauli_aiCurvePrice wolfgang_pauli_aiInitialPrice
  omega

theorem wolfgang_pauli_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : wolfgang_pauli_aiDisburse st caller amt = none := by
  simp [wolfgang_pauli_aiDisburse, hAuth]

theorem wolfgang_pauli_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : wolfgang_pauli_aiDisburse st caller amt = none := by
  unfold wolfgang_pauli_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
