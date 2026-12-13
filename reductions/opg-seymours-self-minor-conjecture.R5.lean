import OMAStatements.S_opg_seymours_self_minor_conjecture

/-!
Reduction R5 of Seymour's self-minor conjecture: the endomorphism split.

R1-R4 split the statement by graph structure (components, rays, rayless, word-encoded
pieces). This split is orthogonal to all of them. It separates the graphs that carry a
non-surjective adjacency-preserving self-embedding, where a proper self-minor is produced
by shifting singleton branch sets, from the graphs every such self-embedding of which is
surjective. The second class is the case the earlier checker pass could not close: it got
as far as "such embeddings are surjective" and was left with `⊢ False`.

H1 and H2 are the two sides of a case split on the existence of that embedding, so `main`
is immediate and nothing here assumes more than the target. The proof of H1 is included
below (`self_minor_of_shift`) because it is already complete: H1 only has to be packaged.
-/

namespace OMA.R_opg_seymours_self_minor_conjecture_R5

open OMA.S_opg_seymours_self_minor_conjecture

/-- The hypothesis of the split: an injective adjacency-preserving self-map that is not
surjective, i.e. a shift that omits at least one vertex. -/
private def HasShift {V : Type*} (G : SimpleGraph V) : Prop :=
  ∃ f : V → V, Function.Injective f ∧ ¬ Function.Surjective f ∧
    ∀ u v, G.Adj u v → G.Adj (f u) (f v)

/-- A shift closes the problem: take the singleton branch sets `{f v}`. Disjointness is
injectivity, the branch sets are connected singletons, adjacency is pushed forward by the
hypothesis, and any vertex outside the range of `f` is deleted. -/
private theorem self_minor_of_shift {V : Type*} {G : SimpleGraph V} (h : HasShift G) :
    ∃ B : V → Set V, IsSelfMinorModel G B ∧ IsProperModel G B := by
  obtain ⟨f, hinj, hns, hhom⟩ := h
  have hex : ∃ w, ∀ v, f v ≠ w := by
    by_contra hc
    apply hns
    intro w
    by_contra h
    simp only [not_exists] at h
    exact hc ⟨w, h⟩
  obtain ⟨w, hw⟩ := hex
  refine ⟨fun v => {f v}, ⟨?_, ?_, ?_⟩, Or.inl ⟨w, ?_⟩⟩
  · intro v
    haveI : Nonempty ↥({f v} : Set V) := ⟨⟨f v, rfl⟩⟩
    haveI : Subsingleton ↥({f v} : Set V) := ⟨fun a b => Subtype.ext (by rw [a.2, b.2])⟩
    exact SimpleGraph.Connected.of_subsingleton
  · intro u v huv
    simp only [Set.disjoint_singleton_left, Set.mem_singleton_iff]
    exact fun h => huv (hinj h)
  · intro u v huv
    exact ⟨f u, by simp, f v, by simp, hhom u v huv⟩
  · intro v hv
    simp only [Set.mem_singleton_iff] at hv
    exact hw v hv.symm

/-- Graphs with a non-surjective self-embedding: the shift case, already closed by
`self_minor_of_shift`. -/
def H1 : Prop :=
  ∀ (V : Type) [Countable V] [Infinite V] (G : SimpleGraph V),
    (∃ f : V → V, Function.Injective f ∧ ¬ Function.Surjective f ∧
      ∀ u v, G.Adj u v → G.Adj (f u) (f v)) →
    ∃ B : V → Set V, IsSelfMinorModel G B ∧ IsProperModel G B

/-- Graphs all of whose injective adjacency-preserving self-maps are surjective. This is the
remaining core: no vertex can be deleted along a self-embedding, so a proper model must
contract or add an edge between non-adjacent branch sets. -/
def H2 : Prop :=
  ∀ (V : Type) [Countable V] [Infinite V] (G : SimpleGraph V),
    (¬ ∃ f : V → V, Function.Injective f ∧ ¬ Function.Surjective f ∧
      ∀ u v, G.Adj u v → G.Adj (f u) (f v)) →
    ∃ B : V → Set V, IsSelfMinorModel G B ∧ IsProperModel G B

theorem main : H1 → H2 → type_of% @OMA.S_opg_seymours_self_minor_conjecture.main := by
  intro h1 h2 V _ _ G
  by_cases h : ∃ f : V → V, Function.Injective f ∧ ¬ Function.Surjective f ∧
      ∀ u v, G.Adj u v → G.Adj (f u) (f v)
  · exact h1 V G h
  · exact h2 V G h

end OMA.R_opg_seymours_self_minor_conjecture_R5
