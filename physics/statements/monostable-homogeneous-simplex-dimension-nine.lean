import Mathlib

/-!
Formal statement of the physics problem monostable-homogeneous-simplex-dimension-nine: Is there a monostable homogeneous simplex in dimension nine?
https://lefttosolve.com/physics/p/monostable-homogeneous-simplex-dimension-nine
State the problem EXACTLY (same system, quantities, limits and conventions). The body of main stays `sorry`:
people review the statement word by word before any proof counts. Written by @theopavlove.

Source (Dawson, Monostatic simplexes, 1985; Dawson and Finbow, Monostatic simplexes III, 2001): let
`Δ ⊆ ℝ^d` be a nondegenerate `d`-simplex of uniform density with centroid `G`, the mean of its vertices.
A facet `F` of `Δ` is *stable* when the orthogonal projection of `G` onto the affine hull of `F` lies in
the relative interior of `F`, that is, `Δ` can rest on `F` on a horizontal floor under gravity. `Δ` is
*monostable* when exactly one of its `d+1` facets is stable. This is the case `d = 9`: ten vertices
`v 0, …, v 9` in `ℝ^9`, hence ten facets, the facet opposite `k` being the convex hull of the other nine.

Encoding, in the idioms of this repository (`EuclideanSpace ℝ (Fin 9)`, `AffineIndependent ℝ v`,
`inner ℝ`):
* "nondegenerate": `AffineIndependent ℝ v`, as in `statements/mo-477283.lean`.
* "uniform density, centroid `G` the mean of the vertices": `G = (1/10) • ∑ m, v m`.
* "the orthogonal projection of `G` onto the affine hull of `F` lies in the relative interior of `F`":
  spelled out without a projection API. `FacetStable v k` asks for barycentric coordinates `t` of a
  point `p = ∑ m, t m • v m` with `t i > 0` for every `i ≠ k` and `t k = 0`, `∑ i, t i = 1` — so `p`
  lies in the relative interior of the facet opposite `k` — and asks that `G - p` be orthogonal to
  every `v j - v k` with `j ≠ k`; those differences span the direction space of the facet's affine
  hull, and the orthogonal projection of a point onto an affine subspace is unique, so `p` is that
  projection. Orthogonality is `inner ℝ _ _ = 0`.
* "monostable": `∃! k : Fin 10, FacetStable v k`, the facets being indexed by the omitted vertex.

`main` asserts the positive answer, which is the question as posed; a disproof of `main` is equally a
settlement. A positive answer is a rational simplex, checkable by exact linear algebra, while a negative
answer needs a nonexistence proof (as Dawson-Finbow-Mak needed for `d = 7, 8`).
-/

namespace OMA.Physics.monostable_homogeneous_simplex_dimension_nine

open scoped BigOperators

/-- The facet of the simplex `v` opposite the vertex `k` is stable: the orthogonal projection of the
centroid `G = (1/10) • ∑ m, v m` onto the affine hull of that facet lies in its relative interior. -/
def FacetStable (v : Fin 10 → EuclideanSpace ℝ (Fin 9)) (k : Fin 10) : Prop :=
  ∃ t : Fin 10 → ℝ,
    (∀ i, i ≠ k → 0 < t i) ∧
    t k = 0 ∧
    (∑ i : Fin 10, t i = 1) ∧
    ∀ j, j ≠ k →
      inner ℝ ((1 / 10 : ℝ) • (∑ m : Fin 10, v m) - (∑ m : Fin 10, t m • v m)) (v j - v k) = 0

/-- In dimension nine there is a monostable homogeneous simplex: ten affinely independent points of
`ℝ^9` such that exactly one facet contains the projection of their centroid in its relative interior. -/
theorem main :
    ∃ v : Fin 10 → EuclideanSpace ℝ (Fin 9),
      AffineIndependent ℝ v ∧ ∃! k : Fin 10, FacetStable v k := by
  sorry

end OMA.Physics.monostable_homogeneous_simplex_dimension_nine
