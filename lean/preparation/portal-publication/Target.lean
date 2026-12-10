import Mathlib

open Matrix
open scoped ComplexOrder Kronecker

def wishpool_target_prop : Prop :=
  let X : Matrix (Fin 2) (Fin 2) ℂ := !![0, 1; 1, 0]
  let Z : Matrix (Fin 2) (Fin 2) ℂ := !![1, 0; 0, -1]
  let binary (A : Matrix (Fin 2) (Fin 2) ℂ) : Prop :=
    A.IsHermitian ∧ (1 - A).PosSemidef ∧ (1 + A).PosSemidef
  let separable (ρ : Matrix (Fin 2 × Fin 2) (Fin 2 × Fin 2) ℂ) : Prop :=
    ρ ∈ convexHull ℝ {σ | ∃ (ρ₁ ρ₂ : Matrix (Fin 2) (Fin 2) ℂ),
      ρ₁.PosSemidef ∧ ρ₁.trace = 1 ∧ ρ₂.PosSemidef ∧ ρ₂.trace = 1 ∧
      σ = Matrix.kroneckerMap (· * ·) ρ₁ ρ₂}
  let admissible (ε : ℝ) (a₁ a₂ b₁ b₂ : Matrix (Fin 2) (Fin 2) ℂ) : Prop :=
    binary a₁ ∧ binary a₂ ∧ binary b₁ ∧ binary b₂ ∧
    2 - 4 * ε ≤ (trace (a₁ * X)).re ∧
    2 - 4 * ε ≤ (trace (a₂ * Z)).re ∧
    2 - 4 * ε ≤ (trace (b₁ * X)).re ∧
    2 - 4 * ε ≤ (trace (b₂ * Z)).re
  let witness (ρ : Matrix (Fin 2 × Fin 2) (Fin 2 × Fin 2) ℂ)
      (a₁ a₂ b₁ b₂ : Matrix (Fin 2) (Fin 2) ℂ) : ℝ :=
    (trace (ρ * (a₁ ⊗ₖ b₁ + a₁ ⊗ₖ b₂ + a₂ ⊗ₖ b₁ - a₂ ⊗ₖ b₂))).re
  let value (ε : ℝ) : ℝ :=
    if ε ≤ 1 / 2 - 1 / (2 * Real.sqrt 2) then
      4 * (1 - 2 * ε) * Real.sqrt (ε * (1 - ε)) +
        Real.sqrt (2 - 16 * ε * (1 - ε) * (1 - 2 * ε) ^ 2)
    else 2
  ∀ ε ∈ Set.Icc (0 : ℝ) 1,
    IsGreatest {w : ℝ | ∃ (ρ : Matrix (Fin 2 × Fin 2) (Fin 2 × Fin 2) ℂ)
      (a₁ a₂ b₁ b₂ : Matrix (Fin 2) (Fin 2) ℂ), separable ρ ∧
        admissible ε a₁ a₂ b₁ b₂ ∧ w = witness ρ a₁ a₂ b₁ b₂} (value ε)
