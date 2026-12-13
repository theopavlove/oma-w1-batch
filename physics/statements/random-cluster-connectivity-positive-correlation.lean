import Mathlib

/-!
Formal statement of the physics problem random-cluster-connectivity-positive-correlation:
Are two connectivity events positively correlated in the random-cluster model below one?
https://lefttosolve.com/physics/p/random-cluster-connectivity-positive-correlation

Let `G = (V, E)` be a finite simple undirected graph, let `0 < q < 1`, and assign to every edge
`e` of `G` a positive real activity `z e`. For an edge set `A ⊆ E` let `k A` be the number of
connected components of the spanning subgraph `(V, A)`, isolated vertices included, and put
`w A = q ^ k A * ∏ e ∈ A, z e`. For an event `B ⊆ 2 ^ E` write `Z B = ∑ A ∈ B, w A` and
`Z = Z (2 ^ E)`. For four distinct vertices `a b c d`, `B a b` is the set of edge sets `A` in
which `a` and `b` are connected by a path, and `B c d` is defined in the same way. The
conjecture (Çiçeksiz--Ravichandran, Conjecture 6.3) is
`Z (B a b ∩ B c d) * Z ≥ Z (B a b) * Z (B c d)`.

Statement written by @theopavlove.
-/

open scoped BigOperators

namespace OMA.Physics.random_cluster_connectivity_positive_correlation

variable {V : Type} [Fintype V] [DecidableEq V]

/-- The spanning subgraph of `V` whose edges are the two-element sets in `A`. -/
abbrev spanningSubgraph (A : Finset (Sym2 V)) : SimpleGraph V :=
  SimpleGraph.fromEdgeSet (A : Set (Sym2 V))

/-- `k A`: the number of connected components of `(V, A)`, isolated vertices included. -/
noncomputable def components (A : Finset (Sym2 V)) : ℕ :=
  Fintype.card (spanningSubgraph A).ConnectedComponent

/-- `w A = q ^ k A * ∏ e ∈ A, z e`, the random-cluster weight of the edge set `A`. -/
noncomputable def weight (q : ℝ) (z : Sym2 V → ℝ) (A : Finset (Sym2 V)) : ℝ :=
  q ^ components A * ∏ e ∈ A, z e

/-- `Z B = ∑ A ∈ B, w A`, the partition function restricted to the event `B`. -/
noncomputable def Z (q : ℝ) (z : Sym2 V → ℝ) (B : Finset (Finset (Sym2 V))) : ℝ :=
  ∑ A ∈ B, weight q z A

/-- `B u v`: the event that `u` and `v` lie in the same component of `(V, A)`. -/
noncomputable def connectedEvent (E : Finset (Sym2 V)) (u v : V) : Finset (Finset (Sym2 V)) :=
  E.powerset.filter fun A => (spanningSubgraph A).Reachable u v

/-- Random-cluster positive correlation for two connectivity events, for every finite simple
graph `G = (V, E)`, every `0 < q < 1`, every positive edge activity `z`, and every four
distinct vertices `a b c d`: `Z (B a b ∩ B c d) * Z ≥ Z (B a b) * Z (B c d)`
(Çiçeksiz--Ravichandran, Conjecture 6.3). -/
theorem main (G : SimpleGraph V) [DecidableRel G.Adj] (q : ℝ) (hq0 : 0 < q) (hq1 : q < 1)
    (z : Sym2 V → ℝ) (hz : ∀ e ∈ G.edgeFinset, 0 < z e) (a b c d : V)
    (hab : a ≠ b) (hac : a ≠ c) (had : a ≠ d) (hbc : b ≠ c) (hbd : b ≠ d) (hcd : c ≠ d) :
    Z q z (connectedEvent G.edgeFinset a b ∩ connectedEvent G.edgeFinset c d)
        * Z q z G.edgeFinset.powerset
      ≥ Z q z (connectedEvent G.edgeFinset a b) * Z q z (connectedEvent G.edgeFinset c d) := by
  sorry

end OMA.Physics.random_cluster_connectivity_positive_correlation
