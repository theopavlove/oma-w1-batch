import OMAReductions.R_PoincareConjecture_poincare_conjecture_R1_H3_R1

-- Reduction PoincareConjecture.poincare_conjecture.R1.H3.R1.H1.R2 of step PoincareConjecture.poincare_conjecture.R1.H3.R1.H1
-- Credit: @theopavlove

namespace OMA.R_PoincareConjecture_poincare_conjecture_R1_H3_R1_H1_R2

open Set Geometry

-- Moise existence only: no combinatorial assumptions on the triangulation.
def H1 : Prop :=
  ∀ (M : Type) [TopologicalSpace M] [T2Space M] [SecondCountableTopology M]
    [CompactSpace M] [ChartedSpace (EuclideanSpace ℝ (Fin 3)) M],
    ∃ (n : ℕ) (K : SimplicialComplex ℝ (EuclideanSpace ℝ (Fin n))),
      K.faces.Finite ∧ Nonempty (M ≃ₜ K.space)

-- Local incidence in a triangulated topological 3-manifold.
def H2 : Prop :=
  ∀ (n : ℕ),
    let E := EuclideanSpace ℝ (Fin n)
    letI : DecidableEq E := Classical.decEq E
    ∀ (K : SimplicialComplex ℝ E) [ChartedSpace (EuclideanSpace ℝ (Fin 3)) K.space],
      K.faces.Finite →
      let link (s : Finset E) := {t | t ∈ K.faces ∧ Disjoint s t ∧ s ∪ t ∈ K.faces}
      let carrier (faces : Set (Finset E)) := ⋃ t ∈ faces, convexHull ℝ (t : Set E)
      (∀ s ∈ K.faces, ∃ t ∈ K.faces, s ⊆ t ∧ t.card = 4) ∧
      (∀ t ∈ K.faces, t.card = 2 → IsConnected (carrier (link t))) ∧
      (∀ t ∈ K.faces, t.card = 3 → ({q : E | {q} ∈ link t} : Set E).ncard = 2)

-- Realize a single vertex star. One route is to realize its triangulated
-- two-sphere link as a convex polyhedron and cone from an interior point.
def H3 : Prop :=
  ∀ (n : ℕ),
    let E := EuclideanSpace ℝ (Fin n)
    letI : DecidableEq E := Classical.decEq E
    ∀ (K : SimplicialComplex ℝ E) [ChartedSpace (EuclideanSpace ℝ (Fin 3)) K.space],
      K.faces.Finite → ∀ p : E, {p} ∈ K.faces →
      let st := {t | t ∈ K.faces ∧ {p} ∪ t ∈ K.faces}
      ∃ f : E → EuclideanSpace ℝ (Fin 3),
        (∀ s ∈ st, ∃ a : E →ᴬ[ℝ] EuclideanSpace ℝ (Fin 3),
          EqOn f a (convexHull ℝ (s : Set E))) ∧
        InjOn f (⋃ t ∈ st, convexHull ℝ (t : Set E))

-- Radon partitions show that an affine map injective on a simplex
-- preserves affine independence of its vertices, even in high codimension.
variable {E : Type} [NormedAddCommGroup E] [NormedSpace ℝ E]
  {s : Finset E} {a : E →ᴬ[ℝ] EuclideanSpace ℝ (Fin 3)}

lemma tetra (hs : AffineIndependent ℝ (Subtype.val : s → E)) (hc : s.card = 4)
    (hinj : InjOn a (convexHull ℝ (s : Set E))) :
    (interior (a '' convexHull ℝ (s : Set E))).Nonempty := by
  classical
  let v := (Subtype.val : s → E)
  have pull (U : Set s) (p : EuclideanSpace ℝ (Fin 3))
      (hp : p ∈ convexHull ℝ ((a ∘ v) '' U)) :
      ∃ t : Finset E, t ⊆ s ∧ (t : Set E) = v '' U ∧
        ∃ x ∈ convexHull ℝ (t : Set E), a x = p := by
    have ht : (v '' U).Finite := (Set.toFinite U).image v
    refine ⟨ht.toFinset, ?_, ht.coe_toFinset, ?_⟩
    · intro z hz
      obtain ⟨i,_,rfl⟩ := ht.mem_toFinset.mp hz
      exact i.property
    · rw [ht.coe_toFinset]
      have image : a '' convexHull ℝ (v '' U) = convexHull ℝ (a '' (v '' U)) :=
        a.toAffineMap.image_convexHull _
      rw [Set.image_comp, ← image] at hp
      exact hp
  have hi : AffineIndependent ℝ (a ∘ v) := by
    by_contra bad
    obtain ⟨U,p,hp,hq⟩ := Convex.radon_partition bad
    obtain ⟨t,ht,et,x,hx,ex⟩ := pull U p hp
    obtain ⟨u,hu,eu,y,hy,ey⟩ := pull Uᶜ p hq
    have hxy := hinj (convexHull_mono (Finset.coe_subset.mpr ht) hx)
      (convexHull_mono (Finset.coe_subset.mpr hu) hy) (ex.trans ey.symm)
    subst y
    have hm : x ∈ convexHull ℝ ((t : Set E) ∩ (u : Set E)) := by
      rw [hs.convexHull_inter ht hu]
      exact ⟨hx,hy⟩
    have hem : (t : Set E) ∩ (u : Set E) = ∅ := by
      rw [et,eu,← Set.image_inter Subtype.val_injective,inter_compl_self,Set.image_empty]
    simp [hem] at hm
  have hr : Set.range (a ∘ v) = a '' (s : Set E) := by
    rw [Set.range_comp]
    simp [v]
  have hm : a '' convexHull ℝ (s : Set E) = convexHull ℝ (a '' (s : Set E)) :=
    a.toAffineMap.image_convexHull _
  rw [hm, interior_convexHull_nonempty_iff_affineSpan_eq_top, ← hr,
    hi.affineSpan_eq_top_iff_card_eq_finrank_add_one]
  simp [hc]

lemma star [DecidableEq E] (K : SimplicialComplex ℝ E)
    (pureK : ∀ s ∈ K.faces, ∃ t ∈ K.faces, s ⊆ t ∧ t.card = 4)
    (p : E) (hp : {p} ∈ K.faces) (f : E → EuclideanSpace ℝ (Fin 3)) :
    let S := {t | t ∈ K.faces ∧ {p} ∪ t ∈ K.faces}
    let T := ⋃ t ∈ S, convexHull ℝ (t : Set E)
    (∀ s ∈ S, ∃ a : E →ᴬ[ℝ] EuclideanSpace ℝ (Fin 3), EqOn f a (convexHull ℝ (s : Set E))) →
    InjOn f T → (interior (f '' T)).Nonempty := by
  intro S T he hi
  obtain ⟨t,ht,hpt,hc⟩ := pureK _ hp
  have h : t ∈ S := ⟨ht, by rwa [Finset.union_eq_right.mpr hpt]⟩
  obtain ⟨b,hb⟩ := he _ h
  have sub : convexHull ℝ (t : Set E) ⊆ T := Set.subset_iUnion₂_of_subset t h Subset.rfl
  have hj : InjOn b (convexHull ℝ (t : Set E)) := by
    intro x hx y hy eq
    exact hi (sub hx) (sub hy) ((hb hx).trans (eq.trans (hb hy).symm))
  apply (tetra (K.indep ht) hc hj).mono
  apply interior_mono
  rintro _ ⟨x,hx,rfl⟩
  exact ⟨x,sub hx,hb hx⟩


theorem main : H1 → H2 → H3 → OMA.R_PoincareConjecture_poincare_conjecture_R1_H3_R1.H1 := by
  intro tri incidence realize M _ _ _ _ _
  obtain ⟨n,K,hfin,⟨e⟩⟩ := tri M
  letI : ChartedSpace (EuclideanSpace ℝ (Fin 3)) K.space := e.chartedSpace
  letI : DecidableEq (EuclideanSpace ℝ (Fin n)) := Classical.decEq _
  obtain ⟨ht,he,hf⟩ := incidence n K hfin
  refine ⟨n,K,hfin,ht,he,hf,?_,⟨e⟩⟩
  intro p hp
  obtain ⟨f,ha,hi⟩ := realize n K hfin p hp
  exact ⟨f,ha,hi,star K ht p hp f ha hi⟩

end OMA.R_PoincareConjecture_poincare_conjecture_R1_H3_R1_H1_R2
