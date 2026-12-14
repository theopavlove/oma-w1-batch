import Mathlib

/-!
Formal statement of the physics problem random-cluster-connectivity-positive-correlation:
Are two connectivity events positively correlated in the random-cluster model below one?
https://lefttosolve.com/physics/p/random-cluster-connectivity-positive-correlation

State the problem EXACTLY (same system, quantities, limits and conventions). The body of main stays `sorry`:
people review the statement word by word before any proof counts. Written by @theopavlove.

Reading of the source (Çiçeksiz–Ravichandran, "Negative Correlations for Forests and the q<1
Random Cluster Model", Conjecture 6.3): the finite simple graph G, the quotient q ∈ (0,1), one
positive activity per edge, the random-cluster weight w(A) = q ^ k(A) * prod_{e in A} z e on edge
sets A ⊆ E, and Z(B) = sum over A in B of w(A), for the events that a is joined to b and that
c is joined to d. The conjecture is Z(Bab ∩ Bcd) * Z ≥ Z(Bab) * Z(Bcd).

Encoding choices, so that a reader can check faithfulness line by line.
* The vertex set is `Fin n`. This is no restriction: every finite V is in bijection with `Fin n`.
* The edge set is a `Finset (Fin n × Fin n)` holding one element per undirected edge, each stored
  with a fixed orientation; `Adj` is orientation-blind, so the graph is undirected, and `hloop`
  says it has no loops, so it is simple. Each edge is stored once, so `z` is read at the stored
  representative and every simple graph with positive activities arises this way. Edge sets are
  the elements of `G.powerset`, and an edge set `A` inherits the stored orientations.
* `Reach A u v` is the reflexive-transitive closure of `Adj A`: a path from `u` to `v` in `(V, A)`.
* `numComponents A` counts the classes of that reachability relation, including isolated vertices:
  it counts the vertices that are the least vertex of their class, and each class has exactly one,
  because `Fin n` is linearly ordered.
* `Z` sums `weight` over the edge sets of `G.powerset` that satisfy the event, as a finite sum with
  an indicator, which is `sum over A in B of w(A)`.
-/

namespace OMA.Physics.random_cluster_connectivity_positive_correlation

/-- `(u, v)` is an edge of the edge set `A`, read without regard to orientation. -/
def Adj {n : ℕ} (A : Finset (Fin n × Fin n)) (u v : Fin n) : Prop :=
  (u, v) ∈ A ∨ (v, u) ∈ A

/-- `Reach A u v`: there is a path from `u` to `v` using only the edges of `A`. -/
inductive Reach {n : ℕ} (A : Finset (Fin n × Fin n)) : Fin n → Fin n → Prop where
  | refl (v : Fin n) : Reach A v v
  | step {u v w : Fin n} (h : Adj A u v) (h' : Reach A v w) : Reach A u w

/-- `k(A)`: the number of connected components of the spanning subgraph `(V, A)`, isolated vertices
included. Each class of `Reach A` has exactly one least vertex, and this counts those. -/
noncomputable def numComponents {n : ℕ} (A : Finset (Fin n × Fin n)) : ℕ := by
  classical
  exact (Finset.univ.filter (fun v : Fin n => ∀ u : Fin n, Reach A u v → v ≤ u)).card

/-- `w(A) = q ^ k(A) * prod_{e in A} z e`, the random-cluster weight of the edge set `A`. -/
noncomputable def weight {n : ℕ} (q : ℝ) (z : Fin n × Fin n → ℝ)
    (A : Finset (Fin n × Fin n)) : ℝ :=
  q ^ numComponents A * ∏ e ∈ A, z e

/-- `Z(B) = sum over A in B of w(A)`, summed over the edge sets `A ⊆ G`. -/
noncomputable def Z {n : ℕ} (q : ℝ) (z : Fin n × Fin n → ℝ) (G : Finset (Fin n × Fin n))
    (B : Finset (Fin n × Fin n) → Prop) : ℝ := by
  classical
  exact ∑ A ∈ G.powerset, if B A then weight q z A else 0

/-- Çiçeksiz–Ravichandran, Conjecture 6.3, finite simple graph case: for every finite simple graph,
every `0 < q < 1`, every choice of positive activities, and every four distinct vertices `a, b, c, d`,
the probability that `a` is joined to `b` and `c` is joined to `d` is at least the product of the
two probabilities, i.e. `Z(Bab ∩ Bcd) * Z ≥ Z(Bab) * Z(Bcd)`. -/
theorem main (n : ℕ) (G : Finset (Fin n × Fin n)) (hloop : ∀ e ∈ G, e.1 ≠ e.2)
    (q : ℝ) (hq0 : 0 < q) (hq1 : q < 1)
    (z : Fin n × Fin n → ℝ) (hz : ∀ e ∈ G, 0 < z e)
    (a b c d : Fin n)
    (hdist : a ≠ b ∧ a ≠ c ∧ a ≠ d ∧ b ≠ c ∧ b ≠ d ∧ c ≠ d) :
    Z q z G (fun A => Reach A a b ∧ Reach A c d) * Z q z G (fun _ => True) ≥
      Z q z G (fun A => Reach A a b) * Z q z G (fun A => Reach A c d) := by
  sorry

end OMA.Physics.random_cluster_connectivity_positive_correlation
