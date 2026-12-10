import Mathlib

open scoped BigOperators Kronecker Matrix ComplexOrder MatrixOrder

/-- The truncated number observable on a system of dimension `d`. -/
noncomputable def boundCoherenceNumberOp (d : ℕ) : Matrix (Fin d) (Fin d) ℂ :=
  Matrix.diagonal fun n => (n.val : ℂ)

/-- Allowed interactions are unitary and commute with the total number observable. -/
def boundCoherenceAllowedUnitary {d : ℕ}
    (v : Matrix (Fin d × Fin d) (Fin d × Fin d) ℂ) : Prop :=
  v ∈ Matrix.unitaryGroup (Fin d × Fin d) ℂ ∧
    v * (boundCoherenceNumberOp d ⊗ₖ 1 + 1 ⊗ₖ boundCoherenceNumberOp d) =
      (boundCoherenceNumberOp d ⊗ₖ 1 + 1 ⊗ₖ boundCoherenceNumberOp d) * v

/-- Retain entries of signed number difference `j`. -/
noncomputable def boundCoherenceMode {d : ℕ} (j : ℤ)
    (ρ : Matrix (Fin d) (Fin d) ℂ) : Matrix (Fin d) (Fin d) ℂ :=
  fun r s => if (r.val : ℤ) - s.val = j then ρ r s else 0

/-- The trace norm of the specified mode. -/
noncomputable def boundCoherenceModeCoherence {d : ℕ} (j : ℤ)
    (ρ : Matrix (Fin d) (Fin d) ℂ) : ℝ :=
  let p := boundCoherenceMode j ρ
  RCLike.re (CFC.sqrt (pᴴ * p)).trace

/-- The first marginal of the transformed pair of identical input states. -/
noncomputable def boundCoherenceFirstMarginal {d : ℕ}
    (v : Matrix (Fin d × Fin d) (Fin d × Fin d) ℂ)
    (ρ : Matrix (Fin d) (Fin d) ℂ) : Matrix (Fin d) (Fin d) ℂ :=
  let joint := v * (ρ ⊗ₖ ρ) * vᴴ
  fun r s => ∑ k : Fin d, joint (r, k) (s, k)

/-- A pure state with equal amplitudes in modulus in the number basis. -/
def boundCoherenceIsMaximallyCoherent {d : ℕ} (ρ : Matrix (Fin d) (Fin d) ℂ) : Prop :=
  ∃ θ : Fin d → ℝ,
    ρ = Matrix.vecMulVec
      (fun n => Complex.exp (θ n * Complex.I) / (Real.sqrt d : ℂ))
      (star (fun n => Complex.exp (θ n * Complex.I) / (Real.sqrt d : ℂ)))

def wishpool_target_prop : Prop :=
  ∀ d : ℕ, 3 ≤ d → ∃ ρ : Matrix (Fin d) (Fin d) ℂ,
    ρ.PosSemidef ∧ ρ.trace = 1 ∧
      ρ * boundCoherenceNumberOp d ≠ boundCoherenceNumberOp d * ρ ∧
      ¬ boundCoherenceIsMaximallyCoherent ρ ∧
      ∀ v, boundCoherenceAllowedUnitary v → ∀ j : ℕ, 1 ≤ j → j ≤ d - 1 →
        boundCoherenceModeCoherence j (boundCoherenceFirstMarginal v ρ) ≤
          boundCoherenceModeCoherence j ρ
