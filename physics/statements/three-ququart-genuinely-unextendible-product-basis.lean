import Mathlib

/-!
Formal statement of the physics problem three-ququart-genuinely-unextendible-product-basis:
Can 24 product states form a genuinely unextendible basis for three ququarts?
https://lefttosolve.com/physics/p/three-ququart-genuinely-unextendible-product-basis
State the problem EXACTLY (same system, quantities, limits and conventions). The body of main stays `sorry`:
people review the statement word by word before any proof counts. Written by @theopavlove.

The problem, in the notation of the brief. Let A = B = C = ℂ^4 with the standard Hermitian inner
product, and let H = A ⊗ B ⊗ C carry the induced product inner product, so that
⟪a ⊗ b ⊗ c, a' ⊗ b' ⊗ c'⟫ = ⟪a, a'⟫ ⟪b, b'⟫ ⟪c, c'⟫.
The question is whether H contains 24 pairwise orthogonal product vectors aᵢ ⊗ bᵢ ⊗ cᵢ, with every
factor aᵢ, bᵢ, cᵢ nonzero (equivalently, every vector aᵢ ⊗ bᵢ ⊗ cᵢ nonzero), whose common orthogonal
complement contains no nonzero vector that is a product across any one of the cuts A|BC, B|CA, C|AB.

Here a vector of ℂ^4 is a function `Fin 4 → ℂ`, a vector of a two-party space such as B ⊗ C is a
function `Fin 4 × Fin 4 → ℂ` (`tp y z` is the product vector y ⊗ z), and `ip` is the Hermitian
inner product `⟪x, y⟫ = ∑ i, conj (x i) * y i` of that coordinate model. A product vector
a ⊗ (b ⊗ c) is nonzero exactly when u ≠ 0 and w ≠ 0 for the two factors of its cut, so the
universal test of the problem reads: for every nonzero u in the one-party factor and every nonzero
`w` in the complementary two-party space -- `w` ranges over the whole joint space, entangled vectors
included -- some i has ⟪u, xᵢ⟫ ⟪w, yᵢ ⊗ zᵢ⟫ ≠ 0, where (xᵢ, yᵢ, zᵢ) is the corresponding cyclic
permutation of (aᵢ, bᵢ, cᵢ). `main` is the existence proposition, so a proof of `main` certifies
existence at size 24 and a proof of `¬ main` rules size 24 out.
-/

namespace OMA.Physics.three_ququart_genuinely_unextendible_product_basis

/-- The Hermitian inner product `⟪x, y⟫ = ∑ i, conj (x i) * y i` on the coordinate space `ι → ℂ`
(with `ι = Fin 4` for a party and `ι = Fin 4 × Fin 4` for a two-party space). -/
noncomputable def ip {ι : Type*} [Fintype ι] (x y : ι → ℂ) : ℂ :=
  Finset.univ.sum (fun i => star (x i) * y i)

/-- The product vector `y ⊗ z` in the coordinate model of a two-party space. -/
noncomputable def tp (y z : Fin 4 → ℂ) : Fin 4 × Fin 4 → ℂ :=
  fun p => y p.1 * z p.2

/-- There are 24 pairwise orthogonal nonzero product vectors `aᵢ ⊗ bᵢ ⊗ cᵢ` in `A ⊗ B ⊗ C`, and for
each of the three cuts `A|BC`, `B|CA`, `C|AB` the common orthogonal complement of the family
contains no nonzero vector that is a product across that cut. -/
def Statement : Prop :=
  ∃ a b c : Fin 24 → Fin 4 → ℂ,
    (∀ i, a i ≠ 0 ∧ b i ≠ 0 ∧ c i ≠ 0) ∧
    (∀ i j, i ≠ j →
      ip (a i) (a j) * ip (b i) (b j) * ip (c i) (c j) = 0) ∧
    -- cut A|BC: nothing nonzero `u ⊗ w` with `u ∈ A` and `w ∈ B ⊗ C` is orthogonal to all of them
    (∀ (u : Fin 4 → ℂ) (w : Fin 4 × Fin 4 → ℂ), u ≠ 0 → w ≠ 0 →
      ∃ i, ip u (a i) * ip w (tp (b i) (c i)) ≠ 0) ∧
    -- cut B|CA
    (∀ (u : Fin 4 → ℂ) (w : Fin 4 × Fin 4 → ℂ), u ≠ 0 → w ≠ 0 →
      ∃ i, ip u (b i) * ip w (tp (c i) (a i)) ≠ 0) ∧
    -- cut C|AB
    (∀ (u : Fin 4 → ℂ) (w : Fin 4 × Fin 4 → ℂ), u ≠ 0 → w ≠ 0 →
      ∃ i, ip u (c i) * ip w (tp (a i) (b i)) ≠ 0)

theorem main : Statement := by
  sorry

end OMA.Physics.three_ququart_genuinely_unextendible_product_basis
