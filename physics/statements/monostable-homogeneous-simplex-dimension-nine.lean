import Mathlib

/-!
Formal statement of the physics problem monostable-homogeneous-simplex-dimension-nine: Is there a monostable homogeneous simplex in dimension nine?
https://lefttosolve.com/physics/p/monostable-homogeneous-simplex-dimension-nine
State the problem EXACTLY (same system, quantities, limits and conventions). The body of main stays `sorry`:
people review the statement word by word before any proof counts. Written by @theopavlove.

The source problem (Dawson-Finbow, Monostatic simplexes): let `Δ ⊆ ℝ^d` be a nondegenerate `d`-simplex
of uniform density with centroid `G`, the mean of its vertices. A facet `F` of `Δ` is *stable* when the
orthogonal projection of `G` onto the affine hull of `F` lies in the relative interior of `F`, i.e. the
simplex can rest on `F` on a horizontal floor under gravity. `Δ` is *monostable* when exactly one of its
`d+1` facets is stable. The question here is `d = 9`, so a simplex has ten vertices `v 0, …, v 9` in
`ℝ^9` and ten facets, the facet opposite `k` being the convex hull of the other nine vertices.

`FacetStable v k` spells out stability without any projection API: the point `p = ∑ i, t i • v i` of the
facet opposite `k` has strictly positive barycentric coordinates `t i` (`i ≠ k`), so it lies in the
relative interior of that facet, and `G - p` is orthogonal to the facet's affine hull, which is spanned
by the differences `v j - v k` (`j ≠ k`); the orthogonal projection of `G` onto an affine subspace is
unique, so `p` is that projection. Orthogonality is written out as a sum over the nine coordinates, so
the statement depends only on the Euclidean structure of `Fin 9 → ℝ`.

A positive answer is a rational simplex and is decidable by exact linear algebra; a negative answer needs
a nonexistence proof. Both settle the statement below.
-/

namespace OMA.Physics.monostable_homogeneous_simplex_dimension_nine

open scoped BigOperators

/-- The facet of the simplex `v` opposite the vertex `k` is stable: the orthogonal projection of the
centroid `G = (1/10) • ∑ m, v m` onto the affine hull of that facet lies in its relative interior. -/
def FacetStable (v : Fin 10 → (Fin 9 → ℝ)) (k : Fin 10) : Prop :=
  ∃ t : Fin 10 → ℝ,
    (∀ i, i ≠ k → 0 < t i) ∧
    t k = 0 ∧
    (∑ i : Fin 10, t i = 1) ∧
    ∀ j, j ≠ k → (∑ r : Fin 9,
      ((1 / 10 : ℝ) * (∑ m : Fin 10, v m r) - (∑ m : Fin 10, t m * v m r)) *
        (v j r - v k r)) = 0

/-- In dimension nine there is a monostable homogeneous simplex: ten affinely independent points of
`ℝ^9` such that exactly one facet contains the projection of their centroid in its relative interior. -/
theorem main :
    ∃ v : Fin 10 → (Fin 9 → ℝ),
      AffineIndependent ℝ v ∧ ∃! k : Fin 10, FacetStable v k := by
  sorry

end OMA.Physics.monostable_homogeneous_simplex_dimension_nine
