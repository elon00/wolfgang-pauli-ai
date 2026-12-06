import LeanVerify.Transitions
namespace LeanVerify
def wolfgang_pauli_aiCurvePrice (supply : Nat) : Nat :=
  wolfgang_pauli_aiInitialPrice + wolfgang_pauli_aiSlope * supply
end LeanVerify
