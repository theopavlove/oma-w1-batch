import OMAReductions.R_Erdos470_erdos_470_variants_odd_weird_10_pow_21_R1_H1_R2_H3_R1_H3_R2_H3_R3_H3_R1_H3_R1_H2_R1_H2_R1_H3_R1_H2_R1_H2_R1_H3_R1_H1_R1_H2_R1_H1_R1_H3_R1_H2_R1
import Mathlib.Tactic

-- Reduction Erdos470.erdos_470.variants.odd_weird_10_pow_21.R1.H1.R2.H3.R1.H3.R2.H3.R3.H3.R1.H3.R1.H2.R1.H2.R1.H3.R1.H2.R1.H2.R1.H3.R1.H1.R1.H2.R1.H1.R1.H3.R1.H2.R1.H2.R1 of step Erdos470.erdos_470.variants.odd_weird_10_pow_21.R1.H1.R2.H3.R1.H3.R2.H3.R3.H3.R1.H3.R1.H2.R1.H2.R1.H3.R1.H2.R1.H2.R1.H3.R1.H1.R1.H2.R1.H1.R1.H3.R1.H2.R1.H2
-- Credit: @theopavlove

namespace OMA.R_Erdos470_erdos_470_variants_odd_weird_10_pow_21_R1_H1_R2_H3_R1_H3_R2_H3_R3_H3_R1_H3_R1_H2_R1_H2_R1_H3_R1_H2_R1_H2_R1_H3_R1_H1_R1_H2_R1_H1_R1_H3_R1_H2_R1_H2_R1

def H1 : Prop :=
  let closes := fun (slots : List (ℕ × ℕ × Bool)) (next remaining bound : ℕ) =>
    ∀ xs ys : List (ℕ × ℕ),
      List.Forall₂ (fun s x =>
        x.1.Prime ∧ s.1 = x.1 ∧ s.2.1 ≤ x.2 ∧ (s.2.2 = true → s.2.1 = x.2)) slots xs ∧
      (ys.foldr (fun x rest cutoff =>
        cutoff ≤ x.1 ∧ 2 < x.1 ∧ x.1.Prime ∧ Odd x.1 ∧ 0 < x.2 ∧ rest (x.1 + 2))
        (fun _ : ℕ => True) next) ∧ ys.length = remaining →
      ((∀ x ∈ xs ++ ys, x.1.Prime) ∧ (xs ++ ys).Pairwise (fun x y => x.1 < y.1)) →
      let n := ((xs ++ ys).map fun (p, e) => p ^ e).prod
      n < bound → n.Abundant → (∀ d ∈ n.properDivisors, d.Deficient) →
      let D := n.properDivisors
      let B : Finset ℕ := {1, 3, 5, 7, 15, 21, 25}
      B ⊆ D ∧ ∀ T : Finset ℕ, B ⊆ T → T ⊆ D →
        (∑ x ∈ T, x) < (∑ x ∈ D, x) - n + 18 →
        ∃ v ∈ D, v ∉ T ∧ v + 35 ≤ ∑ x ∈ T, x
  closes [(3, 1, true), (5, 2, false), (7, 2, false), (61, 1, false), (67, 1, false)] 69 3 (10 ^ 21)

def H2 : Prop :=
  let closes := fun (slots : List (ℕ × ℕ × Bool)) (next remaining bound : ℕ) =>
    ∀ xs ys : List (ℕ × ℕ),
      List.Forall₂ (fun s x =>
        x.1.Prime ∧ s.1 = x.1 ∧ s.2.1 ≤ x.2 ∧ (s.2.2 = true → s.2.1 = x.2)) slots xs ∧
      (ys.foldr (fun x rest cutoff =>
        cutoff ≤ x.1 ∧ 2 < x.1 ∧ x.1.Prime ∧ Odd x.1 ∧ 0 < x.2 ∧ rest (x.1 + 2))
        (fun _ : ℕ => True) next) ∧ ys.length = remaining →
      ((∀ x ∈ xs ++ ys, x.1.Prime) ∧ (xs ++ ys).Pairwise (fun x y => x.1 < y.1)) →
      let n := ((xs ++ ys).map fun (p, e) => p ^ e).prod
      n < bound → n.Abundant → (∀ d ∈ n.properDivisors, d.Deficient) →
      let E := (∑ x ∈ n.properDivisors, x) - n
      E ≠ 2 ∧ E ≠ 14 ∧ E ≠ 17
  closes [(3, 1, true), (5, 2, false), (7, 2, false), (61, 1, false), (67, 1, false)] 69 3 (10 ^ 21)

open Finset

-- The seven smallest fixed divisors sum to 77.  The only low holes are 2, 14, 17.
set_option maxRecDepth 4000 in
set_option maxHeartbeats 800000 in
lemma seed_sums (e : ℕ) (he : e ≤ 59) (h₂ : e ≠ 2) (h₁₄ : e ≠ 14) (h₁₇ : e ≠ 17) :
    ∃ s : Finset ℕ, s ⊆ {1, 3, 5, 7, 15, 21, 25} ∧ (∑ x ∈ s, x) = e := by
  let table : List (Finset ℕ) := [
    ∅,
    {1},
    ∅,
    {3},
    {1,3},
    {5},
    {1,5},
    {7},
    {3,5},
    {1,3,5},
    {3,7},
    {1,3,7},
    {5,7},
    {1,5,7},
    ∅,
    {3,5,7},
    {1,3,5,7},
    ∅,
    {3,15},
    {1,3,15},
    {5,15},
    {1,5,15},
    {7,15},
    {3,5,15},
    {1,3,5,15},
    {3,7,15},
    {1,3,7,15},
    {5,7,15},
    {1,5,7,15},
    {3,5,21},
    {3,5,7,15},
    {1,3,5,7,15},
    {1,3,7,21},
    {5,7,21},
    {1,5,7,21},
    {3,7,25},
    {3,5,7,21},
    {1,3,5,7,21},
    {1,5,7,25},
    {3,15,21},
    {1,3,15,21},
    {5,15,21},
    {1,5,15,21},
    {7,15,21},
    {3,5,15,21},
    {1,3,5,15,21},
    {3,7,15,21},
    {1,3,7,15,21},
    {5,7,15,21},
    {1,5,7,15,21},
    {3,7,15,25},
    {3,5,7,15,21},
    {1,3,5,7,15,21},
    {1,5,7,15,25},
    {3,5,21,25},
    {3,5,7,15,25},
    {1,3,5,7,15,25},
    {1,3,7,21,25},
    {5,7,21,25},
    {1,5,7,21,25}]
  have cert : ∀ i : Fin 60, i.val ≠ 2 → i.val ≠ 14 → i.val ≠ 17 →
      let s := (table[i.val]?).getD ∅
      s ⊆ {1, 3, 5, 7, 15, 21, 25} ∧ (∑ x ∈ s, x) = i.val := by
    unfold table
    decide
  exact ⟨_, cert ⟨e,by omega⟩ h₂ h₁₄ h₁₇⟩

-- A contiguous interval [18, sum T - 18] grows on inserting v ≤ sum T - 35.
lemma greedy (D : Finset ℕ) (E : ℕ)
    (base : ({1, 3, 5, 7, 15, 21, 25} : Finset ℕ) ⊆ D)
    (step : ∀ T : Finset ℕ, ({1, 3, 5, 7, 15, 21, 25} : Finset ℕ) ⊆ T → T ⊆ D →
      (∑ x ∈ T, x) < E + 18 → ∃ v ∈ D, v ∉ T ∧ v + 35 ≤ ∑ x ∈ T, x)
    (h₂ : E ≠ 2) (h₁₄ : E ≠ 14) (h₁₇ : E ≠ 17) :
    ∃ s ⊆ D, (∑ x ∈ s, x) = E := by
  by_cases small : E ≤ 59
  · obtain ⟨s,hs,he⟩ := seed_sums E small h₂ h₁₄ h₁₇
    exact ⟨s,hs.trans base,he⟩
  let B : Finset ℕ := {1, 3, 5, 7, 15, 21, 25}
  have grow (fuel : ℕ) (T : Finset ℕ) (bt : B ⊆ T) (td : T ⊆ D)
      (size : D.card ≤ T.card + fuel)
      (cover : ∀ e : ℕ, 18 ≤ e → e + 18 ≤ ∑ x ∈ T, x →
        ∃ s ⊆ T, (∑ x ∈ s, x) = e) :
      ∃ s ⊆ D, (∑ x ∈ s, x) = E := by
    induction fuel generalizing T with
    | zero =>
      by_cases h : E + 18 ≤ ∑ x ∈ T, x
      · obtain ⟨s,hs,he⟩ := cover E (by omega) h
        exact ⟨s,hs.trans td,he⟩
      obtain ⟨v,hv,hv',_⟩ := step T bt td (by omega)
      have hc := card_le_card (insert_subset hv td)
      rw [card_insert_of_notMem hv'] at hc
      omega
    | succ k ih =>
      by_cases h : E + 18 ≤ ∑ x ∈ T, x
      · obtain ⟨s,hs,he⟩ := cover E (by omega) h
        exact ⟨s,hs.trans td,he⟩
      obtain ⟨v,hv,hv',bound⟩ := step T bt td (by omega)
      refine ih (insert v T) (bt.trans (subset_insert _ _)) (insert_subset hv td) ?_ ?_
      · rw [card_insert_of_notMem hv']
        omega
      intro e lo hi
      rw [sum_insert hv'] at hi
      by_cases old : e + 18 ≤ ∑ x ∈ T, x
      · obtain ⟨s,hs,he⟩ := cover e lo old
        exact ⟨s,hs.trans (subset_insert _ _),he⟩
      obtain ⟨s,hs,he⟩ := cover (e - v) (by omega) (by omega)
      have vs : v ∉ s := fun hvs => hv' (hs hvs)
      refine ⟨insert v s,insert_subset (mem_insert_self _ _) (hs.trans (subset_insert _ _)),?_⟩
      rw [sum_insert vs]
      omega
  refine grow D.card B (by exact Subset.rfl) base (by omega) ?_
  intro e lo hi
  have bsum : (∑ x ∈ B, x) = 77 := by unfold B; decide
  exact seed_sums e (by omega) (by omega) (by omega) (by omega)

theorem main : H1 → H2 → OMA.R_Erdos470_erdos_470_variants_odd_weird_10_pow_21_R1_H1_R2_H3_R1_H3_R2_H3_R3_H3_R1_H3_R1_H2_R1_H2_R1_H3_R1_H2_R1_H2_R1_H3_R1_H1_R1_H2_R1_H1_R1_H3_R1_H2_R1.H2 := by
  intro h₁ h₂
  unfold OMA.R_Erdos470_erdos_470_variants_odd_weird_10_pow_21_R1_H1_R2_H3_R1_H3_R2_H3_R3_H3_R1_H3_R1_H2_R1_H2_R1_H3_R1_H2_R1_H2_R1_H3_R1_H1_R1_H2_R1_H1_R1_H3_R1_H2_R1.H2
  dsimp only
  intro xs ys hfit hsort hbound hw hdef
  let n := ((xs ++ ys).map fun (p, e) => p ^ e).prod
  obtain ⟨base,step⟩ := h₁ xs ys hfit hsort hbound hw.1 hdef
  obtain ⟨ne₂,ne₁₄,ne₁₇⟩ := h₂ xs ys hfit hsort hbound hw.1 hdef
  obtain ⟨s,hs,he⟩ := greedy _ _ base step ne₂ ne₁₄ ne₁₇
  have hw' : n.Weird := hw
  have pos : 0 < n := Nat.pos_of_ne_zero fun hn => Nat.not_weird_zero (hn ▸ hw')
  apply hw'.2
  refine ⟨pos, n.properDivisors \ s, sdiff_subset, ?_⟩
  have eq := sum_sdiff (f := fun d : ℕ => d) hs
  rw [he] at eq
  change (∑ x ∈ n.properDivisors \ s, x) + ((∑ x ∈ n.properDivisors, x) - n) =
    ∑ x ∈ n.properDivisors, x at eq
  have ha : n < ∑ d ∈ n.properDivisors, d := hw'.1
  omega

end OMA.R_Erdos470_erdos_470_variants_odd_weird_10_pow_21_R1_H1_R2_H3_R1_H3_R2_H3_R3_H3_R1_H3_R1_H2_R1_H2_R1_H3_R1_H2_R1_H2_R1_H3_R1_H1_R1_H2_R1_H1_R1_H3_R1_H2_R1_H2_R1
