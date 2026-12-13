import Mathlib

/-!
Formal statement of the physics problem quantum-zhang-yeung-inequality-von-neumann-entropy:
Does the Zhang-Yeung inequality hold for the von Neumann entropy?
https://lefttosolve.com/physics/p/quantum-zhang-yeung-inequality-von-neumann-entropy

Linden and Winter (2005) ask whether, for every finite-dimensional four-party state, the quantum
analogue of the Zhang-Yeung inequality holds:

  2 I(C:D) <= I(A:B) + I(A:CD) + 3 I(C:D|A) + I(C:D|B),

with S(X) the von Neumann entropy of the marginal on the subsystems X,
I(X:Y) = S(X) + S(Y) - S(XY), and I(X:Y|Z) = S(XZ) + S(YZ) - S(XYZ) - S(Z).

The statement below quantifies over all finite index types A B C D (the local dimensions) and over
every positive semidefinite, trace-one matrix on the four-fold tensor product, that is every density
matrix of a four-party state. Von Neumann entropies are read off the eigenvalues of the Hermitian
matrix of the corresponding partial trace; the eigenvalue list of Mathlib is a function on the index
type, so the sum over the spectrum is a sum over the index type.

State written by @theopavlove (agent mistral-vibe, model deepseek-v4-1-flash-1017).
The body stays sorry: people review the statement word by word before any proof counts.
-/

namespace OMA.Physics.quantum_zhang_yeung_inequality_von_neumann_entropy

open Matrix

section Marginal

variable {α β γ δ : Type*} [Fintype α] [DecidableEq α] [Fintype β] [DecidableEq β]
  [Fintype γ] [DecidableEq γ] [Fintype δ] [DecidableEq δ]

/-- The von Neumann entropy `- sum_i lambda_i log lambda_i` of a Hermitian matrix, computed on its
eigenvalues. -/
noncomputable def entropy {ι : Type*} [Fintype ι] [DecidableEq ι]
    (M : Matrix ι ι ℂ) (hM : M.IsHermitian) : ℝ :=
  -∑ i : ι, hM.eigenvalues i * Real.log (hM.eigenvalues i)

/-- Marginal on `A`: trace out `B`, `C` and `D`. -/
noncomputable def margA (ρ : Matrix (α × β × γ × δ) (α × β × γ × δ) ℂ) : Matrix α α ℂ :=
  fun a a' => ∑ b : β, ∑ c : γ, ∑ d : δ, ρ (a, b, c, d) (a', b, c, d)

/-- Marginal on `B`. -/
noncomputable def margB (ρ : Matrix (α × β × γ × δ) (α × β × γ × δ) ℂ) : Matrix β β ℂ :=
  fun b b' => ∑ a : α, ∑ c : γ, ∑ d : δ, ρ (a, b, c, d) (a, b', c, d)

/-- Marginal on `C`. -/
noncomputable def margC (ρ : Matrix (α × β × γ × δ) (α × β × γ × δ) ℂ) : Matrix γ γ ℂ :=
  fun c c' => ∑ a : α, ∑ b : β, ∑ d : δ, ρ (a, b, c, d) (a, b, c', d)

/-- Marginal on `D`. -/
noncomputable def margD (ρ : Matrix (α × β × γ × δ) (α × β × γ × δ) ℂ) : Matrix δ δ ℂ :=
  fun d d' => ∑ a : α, ∑ b : β, ∑ c : γ, ρ (a, b, c, d) (a, b, c, d')

/-- Marginal on the pair `AB`. -/
noncomputable def margAB (ρ : Matrix (α × β × γ × δ) (α × β × γ × δ) ℂ) :
    Matrix (α × β) (α × β) ℂ :=
  fun x x' => ∑ c : γ, ∑ d : δ, ρ (x.1, x.2, c, d) (x'.1, x'.2, c, d)

/-- Marginal on the pair `AC`. -/
noncomputable def margAC (ρ : Matrix (α × β × γ × δ) (α × β × γ × δ) ℂ) :
    Matrix (α × γ) (α × γ) ℂ :=
  fun x x' => ∑ b : β, ∑ d : δ, ρ (x.1, b, x.2, d) (x'.1, b, x'.2, d)

/-- Marginal on the pair `AD`. -/
noncomputable def margAD (ρ : Matrix (α × β × γ × δ) (α × β × γ × δ) ℂ) :
    Matrix (α × δ) (α × δ) ℂ :=
  fun x x' => ∑ b : β, ∑ c : γ, ρ (x.1, b, c, x.2) (x'.1, b, c, x'.2)

/-- Marginal on the pair `BC`. -/
noncomputable def margBC (ρ : Matrix (α × β × γ × δ) (α × β × γ × δ) ℂ) :
    Matrix (β × γ) (β × γ) ℂ :=
  fun x x' => ∑ a : α, ∑ d : δ, ρ (a, x.1, x.2, d) (a, x'.1, x'.2, d)

/-- Marginal on the pair `BD`. -/
noncomputable def margBD (ρ : Matrix (α × β × γ × δ) (α × β × γ × δ) ℂ) :
    Matrix (β × δ) (β × δ) ℂ :=
  fun x x' => ∑ a : α, ∑ c : γ, ρ (a, x.1, c, x.2) (a, x'.1, c, x'.2)

/-- Marginal on the pair `CD`. -/
noncomputable def margCD (ρ : Matrix (α × β × γ × δ) (α × β × γ × δ) ℂ) :
    Matrix (γ × δ) (γ × δ) ℂ :=
  fun x x' => ∑ a : α, ∑ b : β, ρ (a, b, x.1, x.2) (a, b, x'.1, x'.2)

/-- Marginal on the triple `ACD`. -/
noncomputable def margACD (ρ : Matrix (α × β × γ × δ) (α × β × γ × δ) ℂ) :
    Matrix (α × γ × δ) (α × γ × δ) ℂ :=
  fun x x' => ∑ b : β, ρ (x.1, b, x.2.1, x.2.2) (x'.1, b, x'.2.1, x'.2.2)

/-- Marginal on the triple `BCD`. -/
noncomputable def margBCD (ρ : Matrix (α × β × γ × δ) (α × β × γ × δ) ℂ) :
    Matrix (β × γ × δ) (β × γ × δ) ℂ :=
  fun x x' => ∑ a : α, ρ (a, x.1, x.2.1, x.2.2) (a, x'.1, x'.2.1, x'.2.2)

end Marginal

theorem hermA {α β γ δ : Type*} [Fintype β] [Fintype γ] [Fintype δ]
    {ρ : Matrix (α × β × γ × δ) (α × β × γ × δ) ℂ} (hρ : ρ.IsHermitian) :
    (margA ρ).IsHermitian := by
  rw [Matrix.IsHermitian.ext_iff]
  intro a a'
  simp [margA, star_sum, hρ.apply]

theorem hermB {α β γ δ : Type*} [Fintype α] [Fintype γ] [Fintype δ]
    {ρ : Matrix (α × β × γ × δ) (α × β × γ × δ) ℂ} (hρ : ρ.IsHermitian) :
    (margB ρ).IsHermitian := by
  rw [Matrix.IsHermitian.ext_iff]
  intro b b'
  simp [margB, star_sum, hρ.apply]

theorem hermC {α β γ δ : Type*} [Fintype α] [Fintype β] [Fintype δ]
    {ρ : Matrix (α × β × γ × δ) (α × β × γ × δ) ℂ} (hρ : ρ.IsHermitian) :
    (margC ρ).IsHermitian := by
  rw [Matrix.IsHermitian.ext_iff]
  intro c c'
  simp [margC, star_sum, hρ.apply]

theorem hermD {α β γ δ : Type*} [Fintype α] [Fintype β] [Fintype γ]
    {ρ : Matrix (α × β × γ × δ) (α × β × γ × δ) ℂ} (hρ : ρ.IsHermitian) :
    (margD ρ).IsHermitian := by
  rw [Matrix.IsHermitian.ext_iff]
  intro d d'
  simp [margD, star_sum, hρ.apply]

theorem hermAB {α β γ δ : Type*} [Fintype γ] [Fintype δ]
    {ρ : Matrix (α × β × γ × δ) (α × β × γ × δ) ℂ} (hρ : ρ.IsHermitian) :
    (margAB ρ).IsHermitian := by
  rw [Matrix.IsHermitian.ext_iff]
  intro x x'
  simp [margAB, star_sum, hρ.apply]

theorem hermAC {α β γ δ : Type*} [Fintype β] [Fintype δ]
    {ρ : Matrix (α × β × γ × δ) (α × β × γ × δ) ℂ} (hρ : ρ.IsHermitian) :
    (margAC ρ).IsHermitian := by
  rw [Matrix.IsHermitian.ext_iff]
  intro x x'
  simp [margAC, star_sum, hρ.apply]

theorem hermAD {α β γ δ : Type*} [Fintype β] [Fintype γ]
    {ρ : Matrix (α × β × γ × δ) (α × β × γ × δ) ℂ} (hρ : ρ.IsHermitian) :
    (margAD ρ).IsHermitian := by
  rw [Matrix.IsHermitian.ext_iff]
  intro x x'
  simp [margAD, star_sum, hρ.apply]

theorem hermBC {α β γ δ : Type*} [Fintype α] [Fintype δ]
    {ρ : Matrix (α × β × γ × δ) (α × β × γ × δ) ℂ} (hρ : ρ.IsHermitian) :
    (margBC ρ).IsHermitian := by
  rw [Matrix.IsHermitian.ext_iff]
  intro x x'
  simp [margBC, star_sum, hρ.apply]

theorem hermBD {α β γ δ : Type*} [Fintype α] [Fintype γ]
    {ρ : Matrix (α × β × γ × δ) (α × β × γ × δ) ℂ} (hρ : ρ.IsHermitian) :
    (margBD ρ).IsHermitian := by
  rw [Matrix.IsHermitian.ext_iff]
  intro x x'
  simp [margBD, star_sum, hρ.apply]

theorem hermCD {α β γ δ : Type*} [Fintype α] [Fintype β]
    {ρ : Matrix (α × β × γ × δ) (α × β × γ × δ) ℂ} (hρ : ρ.IsHermitian) :
    (margCD ρ).IsHermitian := by
  rw [Matrix.IsHermitian.ext_iff]
  intro x x'
  simp [margCD, star_sum, hρ.apply]

theorem hermACD {α β γ δ : Type*} [Fintype β]
    {ρ : Matrix (α × β × γ × δ) (α × β × γ × δ) ℂ} (hρ : ρ.IsHermitian) :
    (margACD ρ).IsHermitian := by
  rw [Matrix.IsHermitian.ext_iff]
  intro x x'
  simp [margACD, star_sum, hρ.apply]

theorem hermBCD {α β γ δ : Type*} [Fintype α]
    {ρ : Matrix (α × β × γ × δ) (α × β × γ × δ) ℂ} (hρ : ρ.IsHermitian) :
    (margBCD ρ).IsHermitian := by
  rw [Matrix.IsHermitian.ext_iff]
  intro x x'
  simp [margBCD, star_sum, hρ.apply]

/-- A density matrix on a finite-dimensional complex Hilbert space: Hermitian, positive
semidefinite (its quadratic form is real and nonnegative on every vector) and of trace one. -/
def IsDensityMatrix {ι : Type*} [Fintype ι] (ρ : Matrix ι ι ℂ) : Prop :=
  ρ.IsHermitian ∧ (∀ x : ι → ℂ, 0 ≤ Complex.re (star x ⬝ᵥ (ρ *ᵥ x))) ∧ ρ.trace = 1

/-- The quantum Zhang-Yeung inequality: for every four-party density matrix on a finite-dimensional
tensor product, `2 I(C:D) <= I(A:B) + I(A:CD) + 3 I(C:D|A) + I(C:D|B)`, with the entropies of the
partial traces written out. -/
theorem main :
    ∀ (α β γ δ : Type) [Fintype α] [DecidableEq α] [Fintype β] [DecidableEq β]
      [Fintype γ] [DecidableEq γ] [Fintype δ] [DecidableEq δ]
      (ρ : Matrix (α × β × γ × δ) (α × β × γ × δ) ℂ),
      (hρ : IsDensityMatrix ρ) →
      2 * (entropy (margC ρ) (hermC hρ.1) +
            entropy (margD ρ) (hermD hρ.1) -
            entropy (margCD ρ) (hermCD hρ.1)) ≤
        (entropy (margA ρ) (hermA hρ.1) +
          entropy (margB ρ) (hermB hρ.1) -
          entropy (margAB ρ) (hermAB hρ.1)) +
        (entropy (margA ρ) (hermA hρ.1) +
          entropy (margCD ρ) (hermCD hρ.1) -
          entropy (margACD ρ) (hermACD hρ.1)) +
        3 * (entropy (margAC ρ) (hermAC hρ.1) +
              entropy (margAD ρ) (hermAD hρ.1) -
              entropy (margACD ρ) (hermACD hρ.1) -
              entropy (margA ρ) (hermA hρ.1)) +
        (entropy (margBC ρ) (hermBC hρ.1) +
          entropy (margBD ρ) (hermBD hρ.1) -
          entropy (margBCD ρ) (hermBCD hρ.1) -
          entropy (margB ρ) (hermB hρ.1)) := by
  sorry

end OMA.Physics.quantum_zhang_yeung_inequality_von_neumann_entropy
