import Mathlib

open scoped BigOperators

/-- The parity sign of the dot product of the three binary coordinates. -/
private def hoggarCompoundBitSign (z b : ℕ) : GaussianInt :=
  if (z % 2 * (b % 2) + z / 2 % 2 * (b / 2 % 2) + z / 4 % 2 * (b / 4 % 2)) % 2 = 0 then
    1
  else
    -1

/-- Three-qubit Pauli action in the computational basis, up to scalar phase. -/
noncomputable def hoggarCompoundPauli (x z : Fin 8) (u : Fin 8 → ℂ) (b : Fin 8) : ℂ :=
  GaussianInt.toComplex (hoggarCompoundBitSign z.val (b ^^^ x).val) * u (b ^^^ x)

/-- The SIC overlap identity of Eq. (1) in dimension eight. -/
def hoggarCompoundIsSIC (φ : (Fin 8 × Fin 8) → Fin 8 → ℂ) : Prop :=
  ∀ j l, Complex.normSq (star (φ j) ⬝ᵥ φ l) =
    (8 * (if j = l then 1 else 0) + 1) / 9

/-- Eight three-qubit Pauli SICs form a compound with the common Pauli labelling. -/
def wishpool_target_prop : Prop :=
  ∃ f : Fin 8 → Fin 8 → ℂ,
    (∀ k, hoggarCompoundIsSIC (fun j => hoggarCompoundPauli j.1 j.2 (f k))) ∧
    (∀ j : Fin 8 × Fin 8, ∀ k l,
      star (hoggarCompoundPauli j.1 j.2 (f k)) ⬝ᵥ hoggarCompoundPauli j.1 j.2 (f l) =
        if k = l then 1 else 0)
