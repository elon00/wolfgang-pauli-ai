import LeanVerify.Correctness
namespace LeanVerify
def wolfgang_pauli_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (wolfgang_pauli_aiDisburse wolfgang_pauli_aiInitReserve 7 200).isSome = true := by decide
example : wolfgang_pauli_aiDisburse wolfgang_pauli_aiInitReserve 9 200 = none := by decide
example : wolfgang_pauli_aiDisburse wolfgang_pauli_aiInitReserve 7 600 = none := by decide
end LeanVerify
