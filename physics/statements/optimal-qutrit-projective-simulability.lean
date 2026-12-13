import Mathlib

/-!
Formal statement of the physics problem optimal-qutrit-projective-simulability:
Optimal Projective-Simulability Threshold for Qutrit Measurements
https://lefttosolve.com/physics/p/optimal-qutrit-projective-simulability

Let `N ≥ 1` and let `E = (E_1, …, E_N)` be a positive operator-valued measure on `ℂ^3`: the
`E_a` are positive semidefinite complex `3 × 3` matrices with `∑ a, E_a = 1`. Put
`c = (1 + 4 cos (π / 9)) / 6` and depolarize at visibility `c`:
`D(E)_a = c • E_a + (1 - c) * (E_a).trace / 3 • 1`.

The claim is that every such POVM becomes projective-simulable at visibility `c`: there are a
positive integer `L`, real weights `p_λ ≥ 0` with `∑ λ, p_λ = 1`, and matrices `P_{a,λ}` that are
Hermitian projectors, pairwise orthogonal in `a ≠ b`, summing to the identity in `a` for every
`λ`, such that `D(E)_a = ∑ λ, p_λ • P_{a,λ}` for every outcome `a`. Zero projectors are allowed
and all measurements act on the original three-dimensional space.

Statement written by @theopavlove.
-/

open scoped BigOperators Matrix

namespace OMA.Physics.optimal_qutrit_projective_simulability

/-- The visibility constant `c = (1 + 4 cos (π / 9)) / 6`. -/
noncomputable def visibility : ℝ := (1 + 4 * Real.cos (Real.pi / 9)) / 6

/-- A complex matrix is positive semidefinite when it is Hermitian and every expectation value
`x† A x` is a nonnegative real. -/
def IsPSD {n : ℕ} (A : Matrix (Fin n) (Fin n) ℂ) : Prop :=
  A.IsHermitian ∧ ∀ x : Fin n → ℂ, 0 ≤ Complex.re (dotProduct (star x) (A.mulVec x))

/-- A positive operator-valued measure on `ℂ^3` with `N` outcomes. -/
def IsPOVM {N : ℕ} (E : Fin N → Matrix (Fin 3) (Fin 3) ℂ) : Prop :=
  (∀ a, IsPSD (E a)) ∧ ∑ a, E a = 1

/-- The depolarized effect `D_v(E)_a = v • E_a + (1 - v) * (E_a).trace / 3 • 1` at visibility `v`. -/
noncomputable def depolarize {N : ℕ} (v : ℝ) (E : Fin N → Matrix (Fin 3) (Fin 3) ℂ)
    (a : Fin N) : Matrix (Fin 3) (Fin 3) ℂ :=
  (v : ℂ) • E a + ((1 - (v : ℂ)) * (E a).trace / 3) • 1

/-- Every POVM on `ℂ^3` is projective-simulable at visibility `c = (1 + 4 cos (π / 9)) / 6`:
the depolarized effects are a convex combination of projective measurements on `ℂ^3`. -/
theorem main (N : ℕ) (hN : 1 ≤ N) (E : Fin N → Matrix (Fin 3) (Fin 3) ℂ) (hE : IsPOVM E) :
    ∃ L : ℕ, 1 ≤ L ∧ ∃ (p : Fin L → ℝ) (P : Fin L → Fin N → Matrix (Fin 3) (Fin 3) ℂ),
      (∀ l, 0 ≤ p l) ∧
      (∑ l, p l = 1) ∧
      (∀ l a, star (P l a) = P l a) ∧
      (∀ l a, P l a * P l a = P l a) ∧
      (∀ l a b, a ≠ b → P l a * P l b = 0) ∧
      (∀ l, ∑ a, P l a = 1) ∧
      (∀ a, depolarize visibility E a = ∑ l, (p l : ℂ) • P l a) := by
  sorry

end OMA.Physics.optimal_qutrit_projective_simulability
