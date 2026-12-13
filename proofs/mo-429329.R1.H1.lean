import OMAReductions.R_mo_429329_R1

/-!
# Well-definedness of the Lawrence-Krammer-Bigelow representation modulo every prime p

We construct the explicit two-sided inverse `gi p g` of `generatorMatrix p g`
over `Laurent p = AddMonoidAlgebra (ZMod p) (ℤ × ℤ)`, verify both the distant commutation
relations (`i + 2 ≤ j`) and the adjacent Artin braid relations (`i + 1 = j`) on basis vectors,
and lift to a group homomorphism `BraidGroup n →* (Matrices n p)ˣ` via `PresentedGroup.toGroup`.

Credit: @IvanWest33
-/

namespace OMA.MO429329LKB

open OMA.S_mo_429329
open Matrix
open scoped Matrix
noncomputable section

abbrev qL (p : ℕ) : Laurent p := AddMonoidAlgebra.single (1, 0) 1
abbrev qiL (p : ℕ) : Laurent p := AddMonoidAlgebra.single (-1, 0) 1
abbrev tL (p : ℕ) : Laurent p := AddMonoidAlgebra.single (0, 1) 1
abbrev tiL (p : ℕ) : Laurent p := AddMonoidAlgebra.single (0, -1) 1

lemma qm1 (p : ℕ) : qL p * qiL p = 1 := by
  simp [qL, qiL, AddMonoidAlgebra.single_mul_single, AddMonoidAlgebra.one_def]
  rfl

lemma qm2 (p : ℕ) : qiL p * qL p = 1 := by
  rw [mul_comm, qm1]

lemma tm1 (p : ℕ) : tL p * tiL p = 1 := by
  simp [tL, tiL, AddMonoidAlgebra.single_mul_single, AddMonoidAlgebra.one_def]
  rfl

lemma tm2 (p : ℕ) : tiL p * tL p = 1 := by
  rw [mul_comm, tm1]

/-- Basis vector `e_{a, b}` in `PairIndex n → Laurent p`. -/
def eVec {n : ℕ} (p a b : ℕ) : PairIndex n → Laurent p :=
  basisEntry p a b

lemma evs {n : ℕ} (p : ℕ) (s : PairIndex n) :
    eVec (n := n) p s.val.1.val s.val.2.val = fun r => if r = s then 1 else 0 := by
  funext r
  unfold eVec basisEntry
  by_cases hrs : r = s
  · subst hrs; simp
  · have hne : ¬ (r.val.1.val = s.val.1.val ∧ r.val.2.val = s.val.2.val) := by
      rintro ⟨h1, h2⟩
      apply hrs
      apply Subtype.ext
      exact Prod.ext (Fin.ext h1) (Fin.ext h2)
    simp [hrs, hne]

lemma mv {n : ℕ} (p : ℕ) (M : Matrices n p) (s : PairIndex n) :
    M *ᵥ eVec p s.val.1.val s.val.2.val = fun r => M r s := by
  rw [evs]
  funext r
  simp [mulVec, dotProduct]

lemma mvn {n : ℕ} (p : ℕ) (M : Matrices n p) {a b : ℕ}
    (hab : a < b) (hb : b < n) :
    M *ᵥ eVec p a b = fun r => M r ⟨(⟨a, hab.trans hb⟩, ⟨b, hb⟩), hab⟩ :=
  mv p M ⟨(⟨a, hab.trans hb⟩, ⟨b, hb⟩), hab⟩

lemma meq {n : ℕ} {p : ℕ} {A B : Matrices n p}
    (h : ∀ s : PairIndex n, A *ᵥ eVec p s.val.1.val s.val.2.val = B *ᵥ eVec p s.val.1.val s.val.2.val) :
    A = B := by
  funext r s
  have hs := congr_fun (h s) r
  simpa [mv] using hs

lemma omv {n : ℕ} (p : ℕ) {a b : ℕ} (_hab : a < b) (_hb : b < n) :
    (1 : Matrices n p) *ᵥ eVec p a b = eVec p a b := by
  rw [one_mulVec]

/-- Explicit inverse of `generatorMatrix p g`. -/
def gi {n : ℕ} (p : ℕ) (g : Generator n) : Matrices n p :=
  fun r s =>
    let i := g.val
    let j := s.val.1.val
    let k := s.val.2.val
    let qi : Laurent p := qiL p
    let ti : Laurent p := tiL p
    let e := fun a b => basisEntry p a b r
    if i + 1 = j then
      e i k
    else if i = j ∧ i + 1 = k then
      -(ti * qi ^ 2) * e j k
    else if i = j then
      qi * e (j + 1) k + (1 - qi) * e j k + (qi - qi ^ 2) * ti * e i (i + 1)
    else if i + 1 = k then
      e j i
    else if i = k then
      qi * e j (k + 1) + (1 - qi) * e j k - (qi - qi ^ 2) * e i (i + 1)
    else
      e j k

-- Action of `generatorMatrix p g` on basis vectors `eVec p j k` (with `j < k < n`).
lemma gc1 {n : ℕ} (p : ℕ) (g : Generator n) {j k : ℕ}
    (hjk : j < k) (hk : k < n) (h1 : g.val + 1 = j) :
    generatorMatrix p g *ᵥ eVec p j k =
      qL p • eVec p g.val k + (qL p ^ 2 - qL p) • eVec p g.val j + (1 - qL p) • eVec p j k := by
  rw [mvn p _ hjk hk]
  funext r
  subst h1
  simp [generatorMatrix, eVec, qL]

lemma gc2 {n : ℕ} (p : ℕ) (g : Generator n) {j k : ℕ}
    (hjk : j < k) (hk : k < n) (h1 : g.val = j) (h2 : g.val + 1 = k) :
    generatorMatrix p g *ᵥ eVec p j k = -(tL p * qL p ^ 2) • eVec p j k := by
  rw [mvn p _ hjk hk]
  funext r
  subst h1; subst h2
  simp [generatorMatrix, eVec, qL, tL]

lemma gc3 {n : ℕ} (p : ℕ) (g : Generator n) {j k : ℕ}
    (hjk : j < k) (hk : k < n) (h1 : g.val = j) (h2 : g.val + 1 ≠ k) :
    generatorMatrix p g *ᵥ eVec p j k = eVec p (j + 1) k := by
  rw [mvn p _ hjk hk]
  funext r
  subst h1
  simp [generatorMatrix, eVec, h2]

lemma gc4 {n : ℕ} (p : ℕ) (g : Generator n) {j k : ℕ}
    (hjk : j < k) (hk : k < n) (h1 : g.val + 1 = k) (h2 : g.val ≠ j) :
    generatorMatrix p g *ᵥ eVec p j k =
      qL p • eVec p j g.val + (1 - qL p) • eVec p j k - ((qL p ^ 2 - qL p) * tL p) • eVec p g.val k := by
  rw [mvn p _ hjk hk]
  funext r
  subst h1
  have hne : g.val + 1 ≠ j := by omega
  simp [generatorMatrix, eVec, qL, tL, hne, h2, mul_assoc]

lemma gc5 {n : ℕ} (p : ℕ) (g : Generator n) {j k : ℕ}
    (hjk : j < k) (hk : k < n) (h1 : g.val = k) :
    generatorMatrix p g *ᵥ eVec p j k = eVec p j (k + 1) := by
  rw [mvn p _ hjk hk]
  funext r
  subst h1
  have hne1 : g.val + 1 ≠ j := by omega
  have hne2 : g.val ≠ j := by omega
  simp [generatorMatrix, eVec, hne1, hne2]

lemma gc6 {n : ℕ} (p : ℕ) (g : Generator n) {j k : ℕ}
    (hjk : j < k) (hk : k < n)
    (h1 : g.val + 1 ≠ j) (h2 : g.val ≠ j) (h3 : g.val + 1 ≠ k) (h4 : g.val ≠ k) :
    generatorMatrix p g *ᵥ eVec p j k = eVec p j k := by
  rw [mvn p _ hjk hk]
  funext r
  simp [generatorMatrix, eVec, h1, h2, h3, h4]

-- Action of `gi p g` on basis vectors `eVec p j k`.
lemma ic1 {n : ℕ} (p : ℕ) (g : Generator n) {j k : ℕ}
    (hjk : j < k) (hk : k < n) (h1 : g.val + 1 = j) :
    gi p g *ᵥ eVec p j k = eVec p g.val k := by
  rw [mvn p _ hjk hk]
  funext r
  subst h1
  simp [gi, eVec]

lemma ic2 {n : ℕ} (p : ℕ) (g : Generator n) {j k : ℕ}
    (hjk : j < k) (hk : k < n) (h1 : g.val = j) (h2 : g.val + 1 = k) :
    gi p g *ᵥ eVec p j k = -(tiL p * qiL p ^ 2) • eVec p j k := by
  rw [mvn p _ hjk hk]
  funext r
  subst h1; subst h2
  simp [gi, eVec, qiL, tiL]

lemma ic3 {n : ℕ} (p : ℕ) (g : Generator n) {j k : ℕ}
    (hjk : j < k) (hk : k < n) (h1 : g.val = j) (h2 : g.val + 1 ≠ k) :
    gi p g *ᵥ eVec p j k =
      qiL p • eVec p (j + 1) k + (1 - qiL p) • eVec p j k +
        ((qiL p - qiL p ^ 2) * tiL p) • eVec p g.val (g.val + 1) := by
  rw [mvn p _ hjk hk]
  funext r
  subst h1
  simp [gi, eVec, qiL, tiL, h2, mul_assoc]

lemma ic4 {n : ℕ} (p : ℕ) (g : Generator n) {j k : ℕ}
    (hjk : j < k) (hk : k < n) (h1 : g.val + 1 = k) (h2 : g.val ≠ j) :
    gi p g *ᵥ eVec p j k = eVec p j g.val := by
  rw [mvn p _ hjk hk]
  funext r
  subst h1
  have hne : g.val + 1 ≠ j := by omega
  simp [gi, eVec, hne, h2]

lemma ic5 {n : ℕ} (p : ℕ) (g : Generator n) {j k : ℕ}
    (hjk : j < k) (hk : k < n) (h1 : g.val = k) :
    gi p g *ᵥ eVec p j k =
      qiL p • eVec p j (k + 1) + (1 - qiL p) • eVec p j k -
        (qiL p - qiL p ^ 2) • eVec p g.val (g.val + 1) := by
  rw [mvn p _ hjk hk]
  funext r
  subst h1
  have hne1 : g.val + 1 ≠ j := by omega
  have hne2 : g.val ≠ j := by omega
  simp [gi, eVec, qiL, hne1, hne2]

lemma ic6 {n : ℕ} (p : ℕ) (g : Generator n) {j k : ℕ}
    (hjk : j < k) (hk : k < n)
    (h1 : g.val + 1 ≠ j) (h2 : g.val ≠ j) (h3 : g.val + 1 ≠ k) (h4 : g.val ≠ k) :
    gi p g *ᵥ eVec p j k = eVec p j k := by
  rw [mvn p _ hjk hk]
  funext r
  simp [gi, eVec, h1, h2, h3, h4]

lemma lc1 (p : ℕ) : -(tL p * qL p ^ 2) * -(tiL p * qiL p ^ 2) = 1 := by
  have hq := qm1 p
  have ht := tm1 p
  calc
    -(tL p * qL p ^ 2) * -(tiL p * qiL p ^ 2)
      = (tL p * tiL p) * (qL p * qiL p) ^ 2 := by ring
    _ = 1 := by rw [ht, hq]; ring

lemma gmi {n : ℕ} (p : ℕ) (g : Generator n) :
    generatorMatrix p g * gi p g = 1 := by
  apply meq
  intro s
  have hjk : s.val.1.val < s.val.2.val := s.property
  have hk : s.val.2.val < n := s.val.2.isLt
  have hg : g.val + 1 < n := by have := g.isLt; omega
  rw [← mulVec_mulVec, one_mulVec]
  set i := g.val
  set j := s.val.1.val
  set k := s.val.2.val
  have hq := qm1 p
  have ht := tm1 p
  by_cases h1 : i + 1 = j
  · rw [ic1 p g hjk hk h1, gc3 p g (by omega) hk rfl (by omega), h1]
  · by_cases h2 : i = j ∧ i + 1 = k
    · rw [ic2 p g hjk hk h2.1 h2.2, mulVec_smul,
        gc2 p g hjk hk h2.1 h2.2, smul_smul, mul_comm, lc1, one_smul]
    · by_cases h3 : i = j
      · have h3' : i + 1 ≠ k := fun h => h2 ⟨h3, h⟩
        rw [ic3 p g hjk hk h3 h3', mulVec_add, mulVec_add,
          mulVec_smul, mulVec_smul, mulVec_smul,
          gc1 p g (by omega) hk (by omega),
          gc3 p g hjk hk h3 h3',
          gc2 p g (by omega) hg rfl rfl]
        funext r
        simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul, ← h3]
        have hc1 : qiL p * qL p = 1 := qm2 p
        have hc2 : qiL p * (1 - qL p) + (1 - qiL p) = 0 := by
          calc qiL p * (1 - qL p) + (1 - qiL p) = 1 - qiL p * qL p := by ring
            _ = 0 := by rw [hc1]; ring
        have hc3 : qiL p * (qL p ^ 2 - qL p) + (qiL p - qiL p ^ 2) * tiL p * -(tL p * qL p ^ 2) = 0 := by
          calc qiL p * (qL p ^ 2 - qL p) + (qiL p - qiL p ^ 2) * tiL p * -(tL p * qL p ^ 2)
              = (qiL p * qL p) * qL p - (qiL p * qL p) - (tL p * tiL p) * ((qiL p * qL p) * qL p - (qiL p * qL p) ^ 2) := by ring
            _ = 0 := by rw [hc1, ht]; ring
        calc qiL p * (qL p * eVec p i k r + (qL p ^ 2 - qL p) * eVec p i (i + 1) r +
                (1 - qL p) * eVec p (i + 1) k r) +
              (1 - qiL p) * eVec p (i + 1) k r +
              (qiL p - qiL p ^ 2) * tiL p * (-(tL p * qL p ^ 2) * eVec p i (i + 1) r)
            = (qiL p * qL p) * eVec p i k r +
              (qiL p * (1 - qL p) + (1 - qiL p)) * eVec p (i + 1) k r +
              (qiL p * (qL p ^ 2 - qL p) + (qiL p - qiL p ^ 2) * tiL p * -(tL p * qL p ^ 2)) *
                eVec p i (i + 1) r := by ring
          _ = eVec p i k r := by rw [hc1, hc2, hc3]; ring
      · by_cases h4 : i + 1 = k
        · rw [ic4 p g hjk hk h4 h3, gc5 p g (by omega) (by omega) rfl]
          change eVec p j (i + 1) = eVec p j k
          rw [h4]
        · by_cases h5 : i = k
          · rw [ic5 p g hjk hk h5, mulVec_sub, mulVec_add,
              mulVec_smul, mulVec_smul, mulVec_smul,
              gc4 p g (by omega) (by omega) (by omega) h3,
              gc5 p g hjk hk h5,
              gc2 p g (by omega) hg rfl rfl]
            funext r
            simp only [Pi.sub_apply, Pi.add_apply, Pi.smul_apply, smul_eq_mul, ← h5]
            have hc1 : qiL p * qL p = 1 := qm2 p
            have hc2 : qiL p * (1 - qL p) + (1 - qiL p) = 0 := by
              calc qiL p * (1 - qL p) + (1 - qiL p) = 1 - qiL p * qL p := by ring
                _ = 0 := by rw [hc1]; ring
            have hc3 : -(qiL p * ((qL p ^ 2 - qL p) * tL p)) - (qiL p - qiL p ^ 2) * -(tL p * qL p ^ 2) = 0 := by
              calc -(qiL p * ((qL p ^ 2 - qL p) * tL p)) - (qiL p - qiL p ^ 2) * -(tL p * qL p ^ 2)
                  = tL p * (-(qiL p * qL p) * qL p + (qiL p * qL p) + (qiL p * qL p) * qL p - (qiL p * qL p) ^ 2) := by ring
                _ = 0 := by rw [hc1]; ring
            calc qiL p * (qL p * eVec p j i r + (1 - qL p) * eVec p j (i + 1) r -
                    (qL p ^ 2 - qL p) * tL p * eVec p i (i + 1) r) +
                  (1 - qiL p) * eVec p j (i + 1) r -
                  (qiL p - qiL p ^ 2) * (-(tL p * qL p ^ 2) * eVec p i (i + 1) r)
                = (qiL p * qL p) * eVec p j i r +
                  (qiL p * (1 - qL p) + (1 - qiL p)) * eVec p j (i + 1) r +
                  (-(qiL p * ((qL p ^ 2 - qL p) * tL p)) - (qiL p - qiL p ^ 2) * -(tL p * qL p ^ 2)) *
                    eVec p i (i + 1) r := by ring
              _ = eVec p j i r := by rw [hc1, hc2, hc3]; ring
          · rw [ic6 p g hjk hk h1 h3 h4 h5, gc6 p g hjk hk h1 h3 h4 h5]

lemma img {n : ℕ} (p : ℕ) (g : Generator n) :
    gi p g * generatorMatrix p g = 1 := by
  apply meq
  intro s
  have hjk : s.val.1.val < s.val.2.val := s.property
  have hk : s.val.2.val < n := s.val.2.isLt
  have hg : g.val + 1 < n := by have := g.isLt; omega
  rw [← mulVec_mulVec, one_mulVec]
  set i := g.val
  set j := s.val.1.val
  set k := s.val.2.val
  have hq := qm1 p
  have ht := tm1 p
  by_cases h1 : i + 1 = j
  · rw [gc1 p g hjk hk h1, mulVec_add, mulVec_add,
      mulVec_smul, mulVec_smul, mulVec_smul,
      ic3 p g (by omega) hk rfl (by omega),
      ic2 p g (by omega) (by omega) rfl h1,
      ic1 p g hjk hk h1]
    funext r
    simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul, ← h1]
    have hc2 : qL p * (1 - qiL p) + (1 - qL p) = 0 := by
      calc qL p * (1 - qiL p) + (1 - qL p) = 1 - qL p * qiL p := by ring
        _ = 0 := by rw [hq]; ring
    have hc3 : qL p * ((qiL p - qiL p ^ 2) * tiL p) + (qL p ^ 2 - qL p) * -(tiL p * qiL p ^ 2) = 0 := by
      calc qL p * ((qiL p - qiL p ^ 2) * tiL p) + (qL p ^ 2 - qL p) * -(tiL p * qiL p ^ 2)
          = tiL p * ((qL p * qiL p) - (qL p * qiL p) * qiL p - (qL p * qiL p) ^ 2 + (qL p * qiL p) * qiL p) := by ring
        _ = 0 := by rw [hq]; ring
    calc qL p * (qiL p * eVec p (i + 1) k r + (1 - qiL p) * eVec p i k r +
            (qiL p - qiL p ^ 2) * tiL p * eVec p i (i + 1) r) +
          (qL p ^ 2 - qL p) * (-(tiL p * qiL p ^ 2) * eVec p i (i + 1) r) +
          (1 - qL p) * eVec p i k r
        = (qL p * qiL p) * eVec p (i + 1) k r +
          (qL p * (1 - qiL p) + (1 - qL p)) * eVec p i k r +
          (qL p * ((qiL p - qiL p ^ 2) * tiL p) + (qL p ^ 2 - qL p) * -(tiL p * qiL p ^ 2)) *
            eVec p i (i + 1) r := by ring
      _ = eVec p (i + 1) k r := by rw [hq, hc2, hc3]; ring
  · by_cases h2 : i = j ∧ i + 1 = k
    · rw [gc2 p g hjk hk h2.1 h2.2, mulVec_smul,
        ic2 p g hjk hk h2.1 h2.2, smul_smul, lc1, one_smul]
    · by_cases h3 : i = j
      · have h3' : i + 1 ≠ k := fun h => h2 ⟨h3, h⟩
        rw [gc3 p g hjk hk h3 h3', ic1 p g (by omega) hk (by omega)]
        change eVec p i k = eVec p j k
        rw [h3]
      · by_cases h4 : i + 1 = k
        · rw [gc4 p g hjk hk h4 h3, mulVec_sub, mulVec_add,
            mulVec_smul, mulVec_smul, mulVec_smul,
            ic5 p g (by omega) (by omega) rfl,
            ic4 p g hjk hk h4 h3,
            ic2 p g (by omega) hk rfl h4]
          funext r
          simp only [Pi.sub_apply, Pi.add_apply, Pi.smul_apply, smul_eq_mul, ← h4]
          have hc2 : qL p * (1 - qiL p) + (1 - qL p) = 0 := by
            calc qL p * (1 - qiL p) + (1 - qL p) = 1 - qL p * qiL p := by ring
              _ = 0 := by rw [hq]; ring
          have hc3 : -(qL p * (qiL p - qiL p ^ 2)) - (qL p ^ 2 - qL p) * tL p * -(tiL p * qiL p ^ 2) = 0 := by
            calc -(qL p * (qiL p - qiL p ^ 2)) - (qL p ^ 2 - qL p) * tL p * -(tiL p * qiL p ^ 2)
                = -(qL p * qiL p) + (qL p * qiL p) * qiL p + (tL p * tiL p) * ((qL p * qiL p) ^ 2 - (qL p * qiL p) * qiL p) := by ring
              _ = 0 := by rw [hq, ht]; ring
          calc qL p * (qiL p * eVec p j (i + 1) r + (1 - qiL p) * eVec p j i r -
                  (qiL p - qiL p ^ 2) * eVec p i (i + 1) r) +
                (1 - qL p) * eVec p j i r -
                (qL p ^ 2 - qL p) * tL p * (-(tiL p * qiL p ^ 2) * eVec p i (i + 1) r)
              = (qL p * qiL p) * eVec p j (i + 1) r +
                (qL p * (1 - qiL p) + (1 - qL p)) * eVec p j i r +
                (-(qL p * (qiL p - qiL p ^ 2)) - (qL p ^ 2 - qL p) * tL p * -(tiL p * qiL p ^ 2)) *
                  eVec p i (i + 1) r := by ring
            _ = eVec p j (i + 1) r := by rw [hq, hc2, hc3]; ring
        · by_cases h5 : i = k
          · rw [gc5 p g hjk hk h5, ic4 p g (by omega) (by omega) (by omega) h3]
            change eVec p j i = eVec p j k
            rw [h5]
          · rw [gc6 p g hjk hk h1 h3 h4 h5, ic6 p g hjk hk h1 h3 h4 h5]

lemma gcf {n : ℕ} (p : ℕ) (a b : Generator n) (hab : a.val + 2 ≤ b.val) :
    generatorMatrix p a * generatorMatrix p b = generatorMatrix p b * generatorMatrix p a := by
  apply meq
  intro s
  have hjk : s.val.1.val < s.val.2.val := s.property
  have hk : s.val.2.val < n := s.val.2.isLt
  have ha : a.val + 1 < n := by have := a.isLt; omega
  have hb : b.val + 1 < n := by have := b.isLt; omega
  rw [← mulVec_mulVec, ← mulVec_mulVec]
  set i := a.val
  set l := b.val
  set j := s.val.1.val
  set k := s.val.2.val
  by_cases ha1 : i + 1 = j
  · by_cases hb4 : l + 1 = k
    · conv_lhs =>
        rw [gc4 p b hjk hk hb4 (by omega)]
        simp only [mulVec_sub, mulVec_add, mulVec_smul]
        rw [gc1 p a (by omega) (by omega) ha1,
          gc1 p a hjk hk ha1,
          gc6 p a (by omega) hk (by omega) (by omega) (by omega) (by omega)]
      conv_rhs =>
        rw [gc1 p a hjk hk ha1]
        simp only [mulVec_add, mulVec_smul]
        rw [gc4 p b (by omega) hk hb4 (by omega),
          gc6 p b (by omega) (by omega) (by omega) (by omega) (by omega) (by omega),
          gc4 p b hjk hk hb4 (by omega)]
      funext r
      simp only [Pi.sub_apply, Pi.add_apply, Pi.smul_apply, smul_eq_mul]
      ring
    · by_cases hb5 : l = k
      · rw [gc5 p b hjk hk hb5,
          gc1 p a (by omega) (by omega) ha1,
          gc1 p a hjk hk ha1,
          mulVec_add, mulVec_add, mulVec_smul, mulVec_smul, mulVec_smul,
          gc5 p b (by omega) hk hb5,
          gc6 p b (by omega) (by omega) (by omega) (by omega) (by omega) (by omega),
          gc5 p b hjk hk hb5]
      · rw [gc6 p b hjk hk (by omega) (by omega) hb4 hb5,
          gc1 p a hjk hk ha1,
          mulVec_add, mulVec_add, mulVec_smul, mulVec_smul, mulVec_smul,
          gc6 p b (by omega) hk (by omega) (by omega) hb4 hb5,
          gc6 p b (by omega) (by omega) (by omega) (by omega) (by omega) (by omega),
          gc6 p b hjk hk (by omega) (by omega) hb4 hb5]
  · by_cases ha2 : i = j ∧ i + 1 = k
    · rw [gc6 p b hjk hk (by omega) (by omega) (by omega) (by omega),
        gc2 p a hjk hk ha2.1 ha2.2, mulVec_smul,
        gc6 p b hjk hk (by omega) (by omega) (by omega) (by omega)]
    · by_cases ha3 : i = j
      · have ha3' : i + 1 ≠ k := fun h => ha2 ⟨ha3, h⟩
        by_cases hb4 : l + 1 = k
        · conv_lhs =>
            rw [gc4 p b hjk hk hb4 (by omega)]
            simp only [mulVec_sub, mulVec_add, mulVec_smul]
            rw [gc3 p a (by omega) (by omega) ha3 (by omega),
              gc3 p a hjk hk ha3 ha3',
              gc6 p a (by omega) hk (by omega) (by omega) (by omega) (by omega)]
          conv_rhs =>
            rw [gc3 p a hjk hk ha3 ha3',
              gc4 p b (by omega) hk hb4 (by omega)]
        · by_cases hb5 : l = k
          · rw [gc5 p b hjk hk hb5,
              gc3 p a (by omega) (by omega) ha3 (by omega),
              gc3 p a hjk hk ha3 ha3',
              gc5 p b (by omega) hk hb5]
          · rw [gc6 p b hjk hk (by omega) (by omega) hb4 hb5,
              gc3 p a hjk hk ha3 ha3',
              gc6 p b (by omega) hk (by omega) (by omega) hb4 hb5]
      · by_cases ha4 : i + 1 = k
        · rw [gc6 p b hjk hk (by omega) (by omega) (by omega) (by omega),
            gc4 p a hjk hk ha4 ha3,
            mulVec_sub, mulVec_add, mulVec_smul, mulVec_smul, mulVec_smul,
            gc6 p b (by omega) (by omega) (by omega) (by omega) (by omega) (by omega),
            gc6 p b hjk hk (by omega) (by omega) (by omega) (by omega),
            gc6 p b (by omega) hk (by omega) (by omega) (by omega) (by omega)]
        · by_cases ha5 : i = k
          · rw [gc6 p b hjk hk (by omega) (by omega) (by omega) (by omega),
              gc5 p a hjk hk ha5,
              gc6 p b (by omega) (by omega) (by omega) (by omega) (by omega) (by omega)]
          · rw [gc6 p a hjk hk ha1 ha3 ha4 ha5]
            by_cases hb1 : l + 1 = j
            · rw [gc1 p b hjk hk hb1,
                mulVec_add, mulVec_add, mulVec_smul, mulVec_smul, mulVec_smul,
                gc6 p a (by omega) hk (by omega) (by omega) (by omega) (by omega),
                gc6 p a (by omega) (by omega) (by omega) (by omega) (by omega) (by omega),
                gc6 p a hjk hk ha1 ha3 ha4 ha5]
            · by_cases hb2 : l = j ∧ l + 1 = k
              · rw [gc2 p b hjk hk hb2.1 hb2.2, mulVec_smul,
                  gc6 p a hjk hk ha1 ha3 ha4 ha5]
              · by_cases hb3 : l = j
                · have hb3' : l + 1 ≠ k := fun h => hb2 ⟨hb3, h⟩
                  rw [gc3 p b hjk hk hb3 hb3',
                    gc6 p a (by omega) hk (by omega) (by omega) (by omega) (by omega)]
                · by_cases hb4 : l + 1 = k
                  · rw [gc4 p b hjk hk hb4 hb3,
                      mulVec_sub, mulVec_add, mulVec_smul, mulVec_smul, mulVec_smul,
                      gc6 p a (by omega) (by omega) ha1 ha3 (by omega) (by omega),
                      gc6 p a hjk hk ha1 ha3 ha4 ha5,
                      gc6 p a (by omega) hk (by omega) (by omega) (by omega) (by omega)]
                  · by_cases hb5 : l = k
                    · rw [gc5 p b hjk hk hb5,
                        gc6 p a (by omega) (by omega) ha1 ha3 (by omega) (by omega)]
                    · rw [gc6 p b hjk hk hb1 hb3 hb4 hb5,
                        gc6 p a hjk hk ha1 ha3 ha4 ha5]

lemma gba {n : ℕ} (p : ℕ) (a b : Generator n) (hab : a.val + 1 = b.val) :
    generatorMatrix p a * generatorMatrix p b * generatorMatrix p a =
      generatorMatrix p b * generatorMatrix p a * generatorMatrix p b := by
  apply meq
  intro s
  have hjk : s.val.1.val < s.val.2.val := s.property
  have hk : s.val.2.val < n := s.val.2.isLt
  have hb : b.val + 1 < n := by have := b.isLt; omega
  rw [← mulVec_mulVec, ← mulVec_mulVec, ← mulVec_mulVec, ← mulVec_mulVec]
  set i := a.val
  set j := s.val.1.val
  set k := s.val.2.val
  -- Split into the 10 cases relative to {i, i+1, i+2}
  by_cases hj0 : j = i
  · by_cases hk1 : k = i + 1
    · -- Case (i, i+1)
      conv_lhs =>
        rw [gc2 p a hjk hk hj0.symm hk1.symm, mulVec_smul, mulVec_smul,
          gc5 p b hjk hk (by omega),
          gc3 p a (by omega) (by omega) hj0.symm (by omega)]
      conv_rhs =>
        rw [gc5 p b hjk hk (by omega),
          gc3 p a (by omega) (by omega) hj0.symm (by omega),
          gc2 p b (by omega) (by omega) (by omega) (by omega)]
    · by_cases hk2 : k = i + 2
      · -- Case (i, i+2)
        conv_lhs =>
          rw [gc3 p a hjk hk hj0.symm (by omega),
            gc2 p b (by omega) hk (by omega) (by omega), mulVec_smul,
            gc1 p a (by omega) hk (by omega)]
        conv_rhs =>
          rw [gc4 p b hjk hk (by omega) (by omega)]
          simp only [mulVec_sub, mulVec_add, mulVec_smul]
          rw [gc2 p a (by omega) (by omega) hj0.symm (by omega),
            gc3 p a hjk hk hj0.symm (by omega),
            gc1 p a (by omega) hk (by omega)]
          simp only [mulVec_sub, mulVec_add, mulVec_smul]
          rw [gc5 p b (j := j) (k := b.val) (by omega) (by omega) rfl,
            gc2 p b (j := j + 1) (k := k) (by omega) hk (by omega) (by omega),
            gc4 p b (j := a.val) (k := k) (by omega) hk (by omega) (by omega),
            gc5 p b (j := a.val) (k := b.val) (by omega) (by omega) rfl,
            gc2 p b (j := b.val) (k := k) (by omega) hk rfl (by omega)]
        funext r
        simp only [Pi.sub_apply, Pi.add_apply, Pi.smul_apply, smul_eq_mul, hj0, hk2, ← hab, i]
        ring
      · -- Case (i, k) with k > i + 2
        conv_lhs =>
          rw [gc3 p a hjk hk hj0.symm (by omega),
            gc3 p b (by omega) hk (by omega) (by omega),
            gc6 p a (by omega) hk (by omega) (by omega) (by omega) (by omega)]
        conv_rhs =>
          rw [gc6 p b hjk hk (by omega) (by omega) (by omega) (by omega),
            gc3 p a hjk hk hj0.symm (by omega),
            gc3 p b (by omega) hk (by omega) (by omega)]
  · by_cases hj1 : j = i + 1
    · by_cases hk2 : k = i + 2
      · -- Case (i+1, i+2)
        conv_lhs =>
          rw [gc1 p a hjk hk hj1.symm]
          simp only [mulVec_sub, mulVec_add, mulVec_smul]
          rw [gc4 p b (by omega) hk (by omega) (by omega),
            gc5 p b (by omega) (by omega) (by omega),
            gc2 p b hjk hk (by omega) (by omega)]
          simp only [mulVec_sub, mulVec_add, mulVec_smul]
          rw [gc2 p a (j := a.val) (k := b.val) (by omega) (by omega) rfl (by omega),
            gc3 p a (j := a.val) (k := k) (by omega) hk rfl (by omega),
            gc1 p a (j := b.val) (k := k) (by omega) hk (by omega),
            gc3 p a (j := a.val) (k := j + 1) (by omega) (by omega) rfl (by omega),
            gc1 p a (j := j) (k := k) hjk hk hj1.symm]
        conv_rhs =>
          rw [gc2 p b hjk hk (by omega) (by omega)]
          simp only [mulVec_smul]
          rw [gc1 p a hjk hk hj1.symm]
          simp only [mulVec_sub, mulVec_add, mulVec_smul]
          rw [gc4 p b (by omega) hk (by omega) (by omega),
            gc5 p b (by omega) (by omega) (by omega),
            gc2 p b hjk hk (by omega) (by omega)]
        funext r
        simp only [Pi.sub_apply, Pi.add_apply, Pi.smul_apply, smul_eq_mul, hj1, hk2, ← hab, i]
        ring
      · -- Case (i+1, k) with k > i + 2
        conv_lhs =>
          rw [gc1 p a hjk hk hj1.symm]
          simp only [mulVec_sub, mulVec_add, mulVec_smul]
          rw [gc6 p b (by omega) hk (by omega) (by omega) (by omega) (by omega),
            gc5 p b (by omega) (by omega) (by omega),
            gc3 p b hjk hk (by omega) (by omega)]
          simp only [mulVec_sub, mulVec_add, mulVec_smul]
          rw [gc3 p a (by omega) hk rfl (by omega),
            gc3 p a (by omega) (by omega) rfl (by omega),
            gc6 p a (by omega) hk (by omega) (by omega) (by omega) (by omega)]
        conv_rhs =>
          rw [gc3 p b hjk hk (by omega) (by omega),
            gc6 p a (by omega) hk (by omega) (by omega) (by omega) (by omega),
            gc1 p b (by omega) hk (by omega)]
        funext r
        simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul, hj1, ← hab, i]
    · by_cases hj2 : j = i + 2
      · -- Case (i+2, k) with k > i + 2
        conv_lhs =>
          rw [gc6 p a hjk hk (by omega) (by omega) (by omega) (by omega),
            gc1 p b hjk hk (by omega)]
          simp only [mulVec_sub, mulVec_add, mulVec_smul]
          rw [gc1 p a (by omega) hk (by omega),
            gc1 p a (by omega) (by omega) (by omega),
            gc6 p a hjk hk (by omega) (by omega) (by omega) (by omega)]
        conv_rhs =>
          rw [gc1 p b hjk hk (by omega)]
          simp only [mulVec_sub, mulVec_add, mulVec_smul]
          rw [gc1 p a (by omega) hk (by omega),
            gc1 p a (by omega) (by omega) (by omega),
            gc6 p a hjk hk (by omega) (by omega) (by omega) (by omega)]
          simp only [mulVec_sub, mulVec_add, mulVec_smul]
          rw [gc6 p b (by omega) hk (by omega) (by omega) (by omega) (by omega),
            gc5 p b (by omega) (by omega) (by omega),
            gc3 p b (by omega) hk (by omega) (by omega),
            gc4 p b (by omega) (by omega) (by omega) (by omega),
            gc2 p b (by omega) (by omega) (by omega) (by omega),
            gc1 p b hjk hk (by omega)]
        funext r
        simp only [Pi.sub_apply, Pi.add_apply, Pi.smul_apply, smul_eq_mul, hj2, ← hab, i]
        ring
      · -- Now j ∉ {i, i+1, i+2}. Split on k ∈ {i, i+1, i+2} vs outside.
        by_cases hk0 : k = i
        · -- Case (j, i) with j < i
          conv_lhs =>
            rw [gc5 p a hjk hk hk0.symm,
              gc5 p b (by omega) (by omega) (by omega),
              gc6 p a (by omega) (by omega) (by omega) (by omega) (by omega) (by omega)]
          conv_rhs =>
            rw [gc6 p b hjk hk (by omega) (by omega) (by omega) (by omega),
              gc5 p a hjk hk hk0.symm,
              gc5 p b (by omega) (by omega) (by omega)]
        · by_cases hk1 : k = i + 1
          · -- Case (j, i+1) with j < i
            conv_lhs =>
              rw [gc4 p a hjk hk hk1.symm (Ne.symm hj0)]
              simp only [mulVec_sub, mulVec_add, mulVec_smul]
              rw [gc6 p b (by omega) (by omega) (by omega) (by omega) (by omega) (by omega),
                gc5 p b hjk hk (by omega),
                gc5 p b (by omega) hk (by omega)]
              simp only [mulVec_sub, mulVec_add, mulVec_smul]
              rw [gc5 p a (by omega) (by omega) rfl,
                gc6 p a (by omega) (by omega) (by omega) (by omega) (by omega) (by omega),
                gc3 p a (by omega) (by omega) rfl (by omega)]
            conv_rhs =>
              rw [gc5 p b hjk hk (by omega),
                gc6 p a (by omega) (by omega) (by omega) (by omega) (by omega) (by omega),
                gc4 p b (by omega) (by omega) (by omega) (by omega)]
            funext r
            simp only [Pi.sub_apply, Pi.add_apply, Pi.smul_apply, smul_eq_mul, hk1, ← hab, i]
          · by_cases hk2 : k = i + 2
            · -- Case (j, i+2) with j < i
              conv_lhs =>
                rw [gc6 p a hjk hk (by omega) (Ne.symm hj0) (by omega) (Ne.symm hk0),
                  gc4 p b hjk hk (by omega) (by omega)]
                simp only [mulVec_sub, mulVec_add, mulVec_smul]
                rw [gc4 p a (by omega) (by omega) (by omega) (Ne.symm hj0),
                  gc6 p a hjk hk (by omega) (Ne.symm hj0) (by omega) (Ne.symm hk0),
                  gc1 p a (by omega) hk (by omega)]
              conv_rhs =>
                rw [gc4 p b hjk hk (by omega) (by omega)]
                simp only [mulVec_sub, mulVec_add, mulVec_smul]
                rw [gc4 p a (by omega) (by omega) (by omega) (Ne.symm hj0),
                  gc6 p a hjk hk (by omega) (Ne.symm hj0) (by omega) (Ne.symm hk0),
                  gc1 p a (by omega) hk (by omega)]
                simp only [mulVec_sub, mulVec_add, mulVec_smul]
                rw [gc6 p b (by omega) (by omega) (by omega) (by omega) (by omega) (by omega),
                  gc5 p b (by omega) (by omega) (by omega),
                  gc5 p b (by omega) (by omega) (by omega),
                  gc4 p b hjk hk (by omega) (by omega),
                  gc4 p b (by omega) hk (by omega) (by omega),
                  gc2 p b (by omega) hk (by omega) (by omega)]
              funext r
              simp only [Pi.sub_apply, Pi.add_apply, Pi.smul_apply, smul_eq_mul, hk2, ← hab, i]
              ring
            · -- Case disjoint from {i, i+1, i+2}
              conv_lhs =>
                rw [gc6 p a hjk hk (by omega) (Ne.symm hj0) (by omega) (Ne.symm hk0),
                  gc6 p b hjk hk (by omega) (by omega) (by omega) (by omega),
                  gc6 p a hjk hk (by omega) (Ne.symm hj0) (by omega) (Ne.symm hk0)]
              conv_rhs =>
                rw [gc6 p b hjk hk (by omega) (by omega) (by omega) (by omega),
                  gc6 p a hjk hk (by omega) (Ne.symm hj0) (by omega) (Ne.symm hk0),
                  gc6 p b hjk hk (by omega) (by omega) (by omega) (by omega)]

def genUnit {n : ℕ} (p : ℕ) (g : Generator n) : (Matrices n p)ˣ :=
  { val := generatorMatrix p g
    inv := gi p g
    val_inv := gmi p g
    inv_val := img p g }

def lkbHom (n p : ℕ) : BraidGroup n →* (Matrices n p)ˣ :=
  PresentedGroup.toGroup (f := genUnit p) <| by
    intro w hw
    rcases hw with ⟨i, j, ⟨hij, rfl⟩ | ⟨hij, rfl⟩⟩
    · simp only [map_mul, map_inv, FreeGroup.lift_apply_of]
      rw [mul_inv_eq_one]
      apply Units.ext
      simpa [genUnit] using gcf p i j hij
    · simp only [map_mul, map_inv, FreeGroup.lift_apply_of]
      rw [mul_inv_eq_one]
      apply Units.ext
      simpa [genUnit] using gba p i j hij

end

end OMA.MO429329LKB

theorem OMA.solution : OMA.R_mo_429329_R1.H1 := by
  intro n p _ _
  refine ⟨OMA.MO429329LKB.lkbHom n p, fun i => ?_⟩
  simp [OMA.MO429329LKB.lkbHom, OMA.MO429329LKB.genUnit, PresentedGroup.toGroup.of]
