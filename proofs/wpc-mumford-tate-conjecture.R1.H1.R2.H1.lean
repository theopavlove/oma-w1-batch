import OMAReductions.R_wpc_mumford_tate_conjecture_R1_H1_R2

open OMA
open OMA.S_wpc_mumford_tate_conjecture

namespace OMA

/-- Multiplication by a complex number, as a real-linear map on coordinate space. -/
def smulC {g : ℕ} (z : ℂ) : (Fin g → ℂ) →ₗ[ℝ] (Fin g → ℂ) where
  toFun x := z • x
  map_add' x y := by
    ext i
    simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul]
    ring
  map_smul' r x := by
    simpa using smul_comm z r x

/-- The real-linear endomorphism of the period space given by multiplication by `z`. -/
noncomputable def hodgeEnd {g : ℕ} (periods : (Fin (2 * g) → ℝ) ≃ₗ[ℝ] (Fin g → ℂ))
    (z : ℂ) : (Fin (2 * g) → ℝ) →ₗ[ℝ] (Fin (2 * g) → ℝ) :=
  periods.symm.toLinearMap ∘ₗ smulC z ∘ₗ periods.toLinearMap

lemma hodgeEnd_single {g : ℕ} (periods : (Fin (2 * g) → ℝ) ≃ₗ[ℝ] (Fin g → ℂ)) (z : ℂ)
    (j : Fin (2 * g)) :
    hodgeEnd periods z (Pi.single j 1)
      = periods.symm (fun a => z * periods (Pi.single j 1) a) := by
  simp only [hodgeEnd, smulC, LinearMap.coe_comp, LinearEquiv.coe_coe, LinearMap.coe_mk,
    AddHom.coe_mk, Function.comp_apply, EmbeddingLike.apply_eq_iff_eq]
  simp [Pi.smul_def, smul_eq_mul]

/-- `hodgeMatrix periods z` is the matrix of `hodgeEnd periods z` in the period basis. -/
lemma hodgeMatrix_eq_toMatrix {g : ℕ} (periods : (Fin (2 * g) → ℝ) ≃ₗ[ℝ] (Fin g → ℂ))
    (z : ℂ) : hodgeMatrix periods z = LinearMap.toMatrix' (hodgeEnd periods z) := by
  ext i j
  rw [LinearMap.toMatrix'_apply, hodgeEnd_single]
  simp [hodgeMatrix]

/-- The Hodge action is multiplicative in the scalar. -/
lemma hodgeEnd_mul {g : ℕ} (periods : (Fin (2 * g) → ℝ) ≃ₗ[ℝ] (Fin g → ℂ)) (z w : ℂ) :
    hodgeEnd periods z * hodgeEnd periods w = hodgeEnd periods (z * w) := by
  ext v
  simp [hodgeEnd, Module.End.mul_apply, smulC, mul_smul]

lemma hodgeMatrix_mul {g : ℕ} (periods : (Fin (2 * g) → ℝ) ≃ₗ[ℝ] (Fin g → ℂ)) (z w : ℂ) :
    hodgeMatrix periods z * hodgeMatrix periods w = hodgeMatrix periods (z * w) := by
  rw [hodgeMatrix_eq_toMatrix, hodgeMatrix_eq_toMatrix, hodgeMatrix_eq_toMatrix,
    ← LinearMap.toMatrix'_mul, hodgeEnd_mul]

lemma hodgeEnd_neg {g : ℕ} (periods : (Fin (2 * g) → ℝ) ≃ₗ[ℝ] (Fin g → ℂ)) :
    hodgeEnd periods (-1) = -1 := by
  ext v
  simp [hodgeEnd, smulC]

/-- The Hodge matrix of `-1` is minus the identity. -/
lemma hodgeMatrix_neg_one {g : ℕ} (periods : (Fin (2 * g) → ℝ) ≃ₗ[ℝ] (Fin g → ℂ)) :
    hodgeMatrix periods (-1) = -1 := by
  have hneg : (-1 : (Fin (2 * g) → ℝ) →ₗ[ℝ] (Fin (2 * g) → ℝ))
      = -(1 : (Fin (2 * g) → ℝ) →ₗ[ℝ] (Fin (2 * g) → ℝ)) := by simp
  rw [hodgeMatrix_eq_toMatrix, hodgeEnd_neg, hneg, map_neg, LinearMap.toMatrix'_one]

end OMA

/-- Multiplication by `I` is a complex structure commuting with the whole Hodge action, so the
Hodge commutant is never the scalars; hypothesis `H1` therefore holds vacuously. -/
theorem OMA.solution : OMA.R_wpc_mumford_tate_conjecture_R1_H1_R2.H1 := by
  intro K _ _ _ A _ _ _ _ ℓ _ P hscalar
  exfalso
  set M : Matrix (Fin (2 * 1)) (Fin (2 * 1)) ℝ := hodgeMatrix P.periods Complex.I with hM
  have hcomm : ∀ z : ℂ, z ≠ 0 → M * hodgeMatrix P.periods z = hodgeMatrix P.periods z * M := by
    intro z _
    have hzi : Complex.I * z = z * Complex.I := by ring
    rw [hM, hodgeMatrix_mul, hodgeMatrix_mul, hzi]
  obtain ⟨c, hc⟩ := hscalar M hcomm
  have hsq : M * M = -1 := by
    rw [hM, hodgeMatrix_mul, Complex.I_mul_I, hodgeMatrix_neg_one]
  have hmul : M * M = (c * c) • (1 : Matrix (Fin (2 * 1)) (Fin (2 * 1)) ℝ) := by
    rw [hc, Matrix.smul_mul, Matrix.mul_smul, Matrix.one_mul, ← smul_smul]
  have hcc : (c * c) • (1 : Matrix (Fin (2 * 1)) (Fin (2 * 1)) ℝ) = -1 := by
    rw [← hmul, hsq]
  have hentry : c * c = -1 := by
    have h00 := congrFun (congrFun hcc (0 : Fin (2 * 1))) (0 : Fin (2 * 1))
    simpa using h00
  have hnn : 0 ≤ c * c := mul_self_nonneg c
  linarith
