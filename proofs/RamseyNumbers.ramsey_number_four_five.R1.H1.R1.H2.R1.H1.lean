import OMAReductions.R_RamseyNumbers_ramsey_number_four_five_R1_H1_R1_H2_R1
import Mathlib

-- Hoisted literals (identical values, written once)
abbrev z0 : Nat := 492542
abbrev z1 : Nat := 493566
abbrev z2 : Nat := 500734
abbrev z3 : Nat := 427006
abbrev z4 : Nat := 484350
abbrev z5 : Nat := 31073279
abbrev z6 : Nat := 502782
abbrev z7 : Nat := 501758
abbrev z8 : Nat := 418814
abbrev z9 : Nat := 428030
abbrev za : Nat := 509950
abbrev zb : Nat := 510974
abbrev zc : Nat := 435198
abbrev zd : Nat := 508926
abbrev ze : Nat := 511998
abbrev zf : Nat := 436222
abbrev zg : Nat := 437246
abbrev zh : Nat := 26878975
abbrev zi : Nat := 353278
abbrev zj : Nat := 361470
abbrev zk : Nat := 429054
abbrev zl : Nat := 32870399
abbrev zm : Nat := 362494
abbrev zn : Nat := 494590
abbrev zo : Nat := 503806
abbrev zp : Nat := 419838
abbrev zq : Nat := 438270
abbrev zr : Nat := 150610881
abbrev zs : Nat := 354302
abbrev zt : Nat := 363518
abbrev zu : Nat := 165283777
abbrev zv : Nat := 513022
abbrev zw : Nat := 287742
abbrev zx : Nat := 150610880
abbrev zy : Nat := 147922883
abbrev zz : Nat := 31672319
abbrev z0a : Nat := 279550
abbrev z0b : Nat := 83672001
abbrev z0c : Nat := 22684671
abbrev z0d : Nat := 198773697
abbrev z0e : Nat := 164696003
abbrev z0f : Nat := 161089473
abbrev z0g : Nat := 150086593
abbrev z0h : Nat := 288766
abbrev z0i : Nat := 253313984
abbrev z0j : Nat := 165290945
abbrev z0k : Nat := 111663043
abbrev z0l : Nat := 345086
abbrev z0m : Nat := 253371332
abbrev z0n : Nat := 253371328
abbrev z0o : Nat := 252797889
abbrev z0p : Nat := 252396483
abbrev z0q : Nat := 236024769
abbrev z0r : Nat := 181477316
abbrev z0s : Nat := 181018563
abbrev z0t : Nat := 165219267
abbrev z0u : Nat := 164696004
abbrev z0v : Nat := 82295747
abbrev z0w : Nat := 253371331
abbrev z0x : Nat := 253371329
abbrev z0y : Nat := 253313985
abbrev z0z : Nat := 252912579
abbrev z1a : Nat := 252797888
abbrev z1b : Nat := 236598209
abbrev z1c : Nat := 236540865
abbrev z1d : Nat := 188362690
abbrev z1e : Nat := 161096641
abbrev z1f : Nat := 161024963
abbrev z1g : Nat := 160501699
abbrev z1h : Nat := 150086595
abbrev z1i : Nat := 150086592
abbrev z1j : Nat := 121488321
abbrev z1k : Nat := 111999937


/-! Exclude an eight-vertex counterexample by checking one-vertex extensions. Stop extending a representative as soon as it contains one of the 25 induced obstructions. -/
open SimpleGraph Finset
namespace EarlyBlockerAtlas

def edge (w i j : ℕ) : Bool :=
  (i != j) && w.testBit (max i j * (max i j - 1) / 2 + min i j)

def extended (n w m i j : ℕ) : Bool :=
  if i = j then false else if i = n then m.testBit j else
    if j = n then m.testBit i else edge w i j

def Represents {n : ℕ} (G : SimpleGraph (Fin n)) (w : ℕ) : Prop :=
  ∃ e : Equiv.Perm (Fin n), ∀ i j, G.Adj (e i) (e j) ↔ edge w i.val j.val = true

def targets : List (ℕ × ℕ) := ([(6,2112),(6,3136),(6,4232),(6,6208),(6,14400),(7,236608),(7,332992),(7,368064),(7,396480),(7,433344),(7,437696),(7,439488),(7,466056),(7,472256),(7,494784),(7,496832),(7,498752),(7,506944),(7,507840),(7,922816),(7,924864),(8,31956160),(8,31960512),(8,59186376),(8,59227328)] : List (ℕ × ℕ))

def Obstruction {n : ℕ} (G : SimpleGraph (Fin n)) : Prop :=
  ∃ p ∈ targets, ∃ e : Fin p.1 ↪ Fin n, ∀ i j, i<j →
    (G.Adj (e i) (e j) ↔ p.2.testBit (j.val*(j.val-1)/2+i.val) = true)

def Census (n : ℕ) (L : List ℕ) : Prop :=
  ∀ G : SimpleGraph (Fin n), G.CliqueFree 3 → Gᶜ.CliqueFree 5 → ¬Obstruction G →
    ∃ w ∈ L, Represents G w

/-- The low ten bits select a representative or an obstruction. Subsequent
base-eight digits list vertices in the candidate extension. -/
def vertex (n c i : ℕ) : Fin (n+1) :=
  ⟨((c / 1024 / 8^i) % 8) % (n+1), Nat.mod_lt _ (by omega)⟩

def MonoCert (n w m c k : ℕ) (colour : Bool) : Prop :=
  ∀ i j : Fin k, i ≠ j →
    vertex n c i.val ≠ vertex n c j.val ∧
    extended n w m (vertex n c i.val).val (vertex n c j.val).val = colour

instance (n w m c k : ℕ) (b : Bool) : Decidable (MonoCert n w m c k b) := by
  unfold MonoCert
  infer_instance

def PermCert (n w m c : ℕ) (L : List ℕ) : Prop :=
  c%1024 < L.length ∧
  (∀ i j : Fin (n+1), vertex n c i.val = vertex n c j.val → i=j) ∧
  ∀ i j : Fin (n+1),
    extended n w m (vertex n c i.val).val (vertex n c j.val).val =
      edge (L.getD (c%1024) 0) i.val j.val

instance (n w m c : ℕ) (L : List ℕ) : Decidable (PermCert n w m c L) := by
  unfold PermCert
  infer_instance

def BlockCert (n w m c : ℕ) : Prop :=
  let ix := c%1024-960
  let p := targets.getD ix (0,0)
  ix<targets.length ∧
  (∀ i j : Fin p.1, vertex n c i.val = vertex n c j.val → i=j) ∧
  ∀ i j : Fin p.1, i<j →
    extended n w m (vertex n c i.val).val (vertex n c j.val).val =
      p.2.testBit (j.val*(j.val-1)/2+i.val)

instance (n w m c : ℕ) : Decidable (BlockCert n w m c) := by
  unfold BlockCert
  infer_instance

def Valid (n w m : ℕ) (L : List ℕ) (c : ℕ) : Prop :=
  if c%1024 = 1022 then MonoCert n w m c 3 true
  else if c%1024 = 1023 then MonoCert n w m c 5 false
  else if 960 ≤ c%1024 then BlockCert n w m c else PermCert n w m c L

instance (n w m : ℕ) (L : List ℕ) (c : ℕ) : Decidable (Valid n w m L c) := by
  unfold Valid
  infer_instance

/-- A bounded Boolean loop for kernel evaluation of a single row. -/
def scan : ℕ → (ℕ → Bool) → Bool
  | 0, _ => true
  | n+1, f => scan n f && f n

theorem scan_at {n i : ℕ} {f : ℕ → Bool} (h : scan n f = true) (hi : i<n) : f i = true := by
  induction n with
  | zero => omega
  | succ n ih =>
    simp only [scan, Bool.and_eq_true] at h
    obtain ⟨h₁,h₂⟩ := h
    rcases Nat.lt_or_eq_of_le (Nat.le_of_lt_succ hi) with hlt | rfl
    · exact ih h₁ hlt
    · exact h₂

def pairs (k : ℕ) (f : ℕ → ℕ → Bool) : Bool :=
  scan k (fun i => scan k (f i))

theorem pair_at {k i j : ℕ} {f : ℕ → ℕ → Bool} (h : pairs k f = true)
    (hi : i<k) (hj : j<k) : f i j = true := scan_at (scan_at h hi) hj

def monoTest (n w m c k : ℕ) (b : Bool) : Bool :=
  pairs k (fun i j => decide (i ≠ j →
    vertex n c i ≠ vertex n c j ∧ extended n w m (vertex n c i).val (vertex n c j).val = b))

theorem mono_sound {n w m c k : ℕ} {b : Bool} (h : monoTest n w m c k b = true) :
    MonoCert n w m c k b := by
  intro i j hij
  exact of_decide_eq_true (pair_at h i.isLt j.isLt) (fun eq ↦ hij (Fin.ext eq))

def permTest (n w m c : ℕ) (L : List ℕ) : Bool :=
  decide (c%1024 < L.length) && pairs (n+1) (fun i j =>
    decide ((vertex n c i = vertex n c j → i=j) ∧
      extended n w m (vertex n c i).val (vertex n c j).val = edge (L.getD (c%1024) 0) i j))

theorem perm_sound {n w m c : ℕ} {L : List ℕ} (h : permTest n w m c L = true) :
    PermCert n w m c L := by
  simp only [permTest, Bool.and_eq_true] at h
  obtain ⟨hi,hp⟩ := h
  exact ⟨of_decide_eq_true hi,fun i j hh ↦ Fin.ext ((of_decide_eq_true (pair_at hp i.isLt j.isLt)).1 hh),
    fun i j ↦ (of_decide_eq_true (pair_at hp i.isLt j.isLt)).2⟩

def blockTest (n w m c : ℕ) : Bool :=
  let ix := c%1024-960
  let p := targets.getD ix (0,0)
  decide (ix < targets.length) && pairs p.1 (fun i j =>
    decide ((vertex n c i = vertex n c j → i=j) ∧ (i<j →
      extended n w m (vertex n c i).val (vertex n c j).val = p.2.testBit (j*(j-1)/2+i))))

theorem block_sound {n w m c : ℕ} (h : blockTest n w m c = true) : BlockCert n w m c := by
  simp only [blockTest, Bool.and_eq_true] at h
  obtain ⟨hi,hp⟩ := h
  exact ⟨of_decide_eq_true hi,fun i j hh ↦ Fin.ext ((of_decide_eq_true (pair_at hp i.isLt j.isLt)).1 hh),
    fun i j ↦ (of_decide_eq_true (pair_at hp i.isLt j.isLt)).2⟩

def test (n w m : ℕ) (L : List ℕ) (c : ℕ) : Bool :=
  if c%1024 = 1022 then monoTest n w m c 3 true
  else if c%1024 = 1023 then monoTest n w m c 5 false
  else if 960 ≤ c%1024 then blockTest n w m c else permTest n w m c L

theorem test_sound {n w m c : ℕ} {L : List ℕ} (h : test n w m L c = true) : Valid n w m L c := by
  unfold test at h
  unfold Valid
  split <;> rename_i h₁
  · exact mono_sound (by simpa [h₁] using h)
  · simp only [if_neg h₁] at h
    split <;> rename_i h₂
    · exact mono_sound (by simpa [h₂] using h)
    · simp only [if_neg h₂] at h
      split <;> rename_i h₃
      · exact block_sound (by simpa [h₃] using h)
      · exact perm_sound (by simpa [h₃] using h)

def Rows (n : ℕ) (old next : List ℕ) : Prop :=
  ∀ w ∈ old, ∀ m : Fin (2^n), ∃ c, Valid n w m.val next c

theorem row_cons {n w : ℕ} {tail next : List ℕ} (data : Array ℕ)
    (ok : scan (2^n) (fun m => test n w m next data[m]!) = true)
    (rest : Rows n tail next) : Rows n (w::tail) next := by
  intro v hv m
  rcases List.mem_cons.mp hv with eq | hmem
  · subst v
    exact ⟨data[m.val]!,test_sound (scan_at (f:=fun z => test n w z next data[z]!) (i:=m.val) ok m.isLt)⟩
  · exact rest _ hmem m

theorem rows_nil {n : ℕ} {next : List ℕ} : Rows n [] next := by
  intro w h
  simp at h

theorem forbidden {V : Type*} [DecidableEq V] {G : SimpleGraph V} {k : ℕ}
    (hG : G.CliqueFree k) (f : Fin k → V)
    (h : ∀ i j, i ≠ j → f i ≠ f j ∧ G.Adj (f i) (f j)) : False := by
  have inj : Function.Injective f := by
    intro i j he
    by_contra hn
    exact (h i j hn).1 he
  apply hG (univ.image f)
  refine ⟨?_, by simp [card_image_of_injective _ inj]⟩
  intro x hx y hy hxy
  obtain ⟨i,_,rfl⟩ := mem_image.mp hx
  obtain ⟨j,_,rfl⟩ := mem_image.mp hy
  exact (h i j (fun he => hxy (congrArg f he))).2

theorem valid_sound {n w m c : ℕ} {L : List ℕ} {G : SimpleGraph (Fin (n+1))}
    (hG : G.CliqueFree 3) (hC : Gᶜ.CliqueFree 5) (e : Equiv.Perm (Fin (n+1)))
    (raw : ∀ i j, G.Adj (e i) (e j) ↔ extended n w m i.val j.val = true)
    (avoid : ¬Obstruction G) (v : Valid n w m L c) : ∃ a ∈ L, Represents G a := by
  unfold Valid at v
  split at v
  · exfalso
    apply forbidden hG (fun i => e (vertex n c i.val))
    intro i j hij
    have hh := v i j hij
    exact ⟨fun he => hh.1 (e.injective he), (raw _ _).mpr hh.2⟩
  · split at v
    · exfalso
      apply forbidden hC (fun i => e (vertex n c i.val))
      intro i j hij
      have hh := v i j hij
      have he : e (vertex n c i.val) ≠ e (vertex n c j.val) := fun eq => hh.1 (e.injective eq)
      refine ⟨he,he,?_⟩
      intro adj
      have hv := (raw _ _).mp adj
      simp only [hh.2] at hv
      contradiction
    · split at v
      · exfalso
        apply avoid
        let ix := c%1024-960
        let p := targets.getD ix (0,0)
        obtain ⟨hlt,hinj,hadj⟩ := v
        refine ⟨p,?_,⟨fun i => e (vertex n c i.val),fun i j h => hinj i j (e.injective h)⟩,?_⟩
        · simp [p,ix,List.getD_eq_getElem?_getD,List.getElem?_eq_getElem hlt]
        · intro i j hij
          change G.Adj (e (vertex n c i.val)) (e (vertex n c j.val)) ↔ _
          rw [raw,hadj i j hij]
      · obtain ⟨hlt,hinj,hmatch⟩ := v
        let f (i : Fin (n+1)) := vertex n c i.val
        have inj : Function.Injective f := fun i j => hinj i j
        let π := Equiv.ofBijective f ⟨inj,Finite.surjective_of_injective inj⟩
        refine ⟨L.getD (c%1024) 0,?_,π.trans e,?_⟩
        · simp [List.getD_eq_getElem?_getD, List.getElem?_eq_getElem hlt]
        · intro i j
          change G.Adj (e (f i)) (e (f j)) ↔ _
          rw [raw, hmatch i j]

def liftPerm {n : ℕ} (e : Equiv.Perm (Fin n)) : Equiv.Perm (Fin (n+1)) where
  toFun := Fin.lastCases (Fin.last n) (fun i => (e i).castSucc)
  invFun := Fin.lastCases (Fin.last n) (fun i => (e.symm i).castSucc)
  left_inv := Fin.lastCases (by simp) (fun i => by simp)
  right_inv := Fin.lastCases (by simp) (fun i => by simp)

theorem lift_last {n : ℕ} (e : Equiv.Perm (Fin n)) :
    liftPerm e (Fin.last n) = Fin.last n := by simp [liftPerm]

theorem lift_old {n : ℕ} (e : Equiv.Perm (Fin n)) (i : Fin n) :
    liftPerm e i.castSucc = (e i).castSucc := by simp [liftPerm]

/-- Every extension of a labeled induced graph occurs in precisely one
neighborhood-mask column, before taking graph isomorphism. -/
theorem extension {n w : ℕ} (G : SimpleGraph (Fin (n+1)))
    (h : Represents (G.comap (Fin.castSucc : Fin n → Fin (n+1))) w) :
    ∃ (m : Fin (2^n)) (e : Equiv.Perm (Fin (n+1))), ∀ i j,
      G.Adj (e i) (e j) ↔ extended n w m.val i.val j.val = true := by
  classical
  obtain ⟨e,he⟩ := h
  change ∀ i j, G.Adj (e i).castSucc (e j).castSucc ↔ edge w i.val j.val = true at he
  let f (i : Fin n) := decide (G.Adj (e i).castSucc (Fin.last n))
  let vec := BitVec.ofBoolListLE (List.ofFn f)
  let m : Fin (2^n) := ⟨vec.toNat, by simpa [vec] using vec.isLt⟩
  have hb (i : Fin n) : m.val.testBit i.val = f i := by
    change (BitVec.ofBoolListLE (List.ofFn f)).getLsbD i.val = _
    rw [BitVec.getLsbD_ofBoolListLE, List.getD_eq_getElem?_getD]
    simp [i.isLt]
  refine ⟨m,liftPerm e,?_⟩
  intro i j
  refine Fin.lastCases ?_ (fun a => ?_) i <;> refine Fin.lastCases ?_ (fun b => ?_) j
  · simp [lift_last,extended]
  · simp [lift_last,lift_old,extended,Ne.symm (Nat.ne_of_lt b.isLt),hb,f,G.adj_comm]
  · simp [lift_last,lift_old,extended,Nat.ne_of_lt a.isLt,hb,f]
  · by_cases eq : a=b
    · subst b
      simp [lift_old,extended]
    · have hv : a.val ≠ b.val := fun h => eq (Fin.ext h)
      simpa only [lift_old, Fin.val_castSucc,extended,if_neg hv,if_neg (Nat.ne_of_lt a.isLt),
        if_neg (Nat.ne_of_lt b.isLt)] using he a b

theorem step {n : ℕ} {old next : List ℕ}
    (previous : Census n old) (checked : Rows n old next) : Census (n+1) next := by
  intro G hG hC avoid
  let H := G.comap (Fin.castSuccEmb : Fin n ↪ Fin (n+1))
  let emb : H ↪g G := SimpleGraph.Embedding.comap Fin.castSuccEmb G
  have hH := hG.comap emb.isContained
  have hHC := hC.comap (SimpleGraph.Embedding.complEquiv emb).isContained
  have absent : ¬Obstruction H := by
    intro obstruction
    apply avoid
    obtain ⟨p,hp,f,hf⟩ := obstruction
    exact ⟨p,hp,f.trans Fin.castSuccEmb,fun i j h => hf i j h⟩
  obtain ⟨w,hw,hrep⟩ := previous H hH hHC absent
  obtain ⟨m,e,raw⟩ := extension G hrep
  obtain ⟨c,hc⟩ := checked w hw m
  exact valid_sound hG hC e raw avoid hc

theorem empty : Census 0 [0] := by
  intro G _ _ _
  exact ⟨0,by simp,Equiv.refl _,fun i => Fin.elim0 i⟩

def cells0_0 : Array ℕ := #[0]

theorem cells0_0_ok : scan (2^0) (fun m => test 0 0 m [0] cells0_0[m]!) = true := by decide +kernel

theorem level1 : Census 1 [0] := by
  apply step empty
  apply row_cons cells0_0 cells0_0_ok
  exact rows_nil

def cells1_0 : Array ℕ := #[8192,8193]

theorem cells1_0_ok : scan (2^1) (fun m => test 1 0 m [0,1] cells1_0[m]!) = true := by decide +kernel

theorem level2 : Census 2 [0,1] := by
  apply step level1
  apply row_cons cells1_0 cells1_0_ok
  exact rows_nil

def cells2_0 : Array ℕ := #[139264,139265,132097,139266]

theorem cells2_0_ok : scan (2^2) (fun m => test 2 0 m [0,2,6] cells2_0[m]!) = true := by decide +kernel

def cells2_1 : Array ℕ := #[81921,17410,81922,140286]

theorem cells2_1_ok : scan (2^2) (fun m => test 2 1 m [0,2,6] cells2_1[m]!) = true := by decide +kernel

theorem level3 : Census 3 [0,2,6] := by
  apply step level2
  apply row_cons cells2_0 cells2_0_ok
  apply row_cons cells2_1 cells2_1_ok
  exact rows_nil

def cells3_0 : Array ℕ := #[1712128,1712129,1704961,1712130,1640449,1654786,1590274,1712131]

theorem cells3_0_ok : scan (2^3) (fun m => test 3 0 m [0,8,24,56,18,26,30] cells3_0[m]!) = true := by decide +kernel

def cells3_1 : Array ℕ := #[1253377,92162,1712132,1712133,1138690,214014,1583109,214014]

theorem cells3_1_ok : scan (2^3) (fun m => test 3 2 m [0,8,24,56,18,26,30] cells3_1[m]!) = true := by decide +kernel

def cells3_2 : Array ℕ := #[1253378,1253381,1246213,1712134,1253379,214014,215038,214014]

theorem cells3_2_ok : scan (2^3) (fun m => test 3 6 m [0,8,24,56,18,26,30] cells3_2[m]!) = true := by decide +kernel

theorem level4 : Census 4 [0,8,24,56,18,26,30] := by
  apply step level3
  apply row_cons cells3_0 cells3_0_ok
  apply row_cons cells3_1 cells3_1_ok
  apply row_cons cells3_2 cells3_2_ok
  exact rows_nil

def cells4_0 : Array ℕ := #[18490367,18489344,18482176,18489345,18417664,18432001,18367489,18489346,17894400,17915905,17851393,18030594,17328129,17514498,16991234,18489347]

theorem cells4_0_ok : scan (2^4) (fun m => test 4 0 m [64,192,448,960,136,200,392,456,216,344,472,504,410] cells4_0[m]!) = true := by decide +kernel

def cells4_1 : Array ℕ := #[14819328,1149953,18489348,18489349,18432004,18432005,18489350,18489351,13729793,zw,16919557,zw,16862213,zw,16919559,zw]

theorem cells4_1_ok : scan (2^4) (fun m => test 4 8 m [64,192,448,960,136,200,392,456,216,344,472,504,410] cells4_1[m]!) = true := by decide +kernel

def cells4_2 : Array ℕ := #[14819329,14819333,14812165,18489352,14747654,18489353,18482185,18489354,13901826,zw,z0h,zw,13701127,zw,z0h,zw]

theorem cells4_2_ok : scan (2^4) (fun m => test 4 24 m [64,192,448,960,136,200,392,456,216,344,472,504,410] cells4_2[m]!) = true := by decide +kernel

def cells4_3 : Array ℕ := #[14819330,14819335,14812167,14819338,14747655,14761994,14697482,18489355,14819331,zw,z0h,zw,289790,zw,z0h,zw]

theorem cells4_3_ok : scan (2^4) (fun m => test 4 56 m [64,192,448,960,136,200,392,456,216,344,472,504,410] cells4_3[m]!) = true := by decide +kernel

def cells4_4 : Array ℕ := #[13901828,1852422,5529606,4411401,10224646,z0a,5443593,z0a,13901830,1716233,z0h,z0h,13701129,z0a,z0h,z0a]

theorem cells4_4_ok : scan (2^4) (fun m => test 4 18 m [64,192,448,960,136,200,392,456,216,344,472,504,410] cells4_4[m]!) = true := by decide +kernel

def cells4_5 : Array ℕ := #[13901829,805895,4475913,691210,10231817,z0a,18489356,z0a,13901831,zw,z0h,zw,13729802,z0a,z0h,z0a]

theorem cells4_5_ok : scan (2^4) (fun m => test 4 26 m [64,192,448,960,136,200,392,456,216,344,472,504,410] cells4_5[m]!) = true := by decide +kernel

def cells4_6 : Array ℕ := #[13901832,813066,4483082,4483083,10231818,z0a,280574,z0a,13901834,zw,z0h,zw,13901835,z0a,280574,z0a]

theorem cells4_6_ok : scan (2^4) (fun m => test 4 30 m [64,192,448,960,136,200,392,456,216,344,472,504,410] cells4_6[m]!) = true := by decide +kernel

theorem level5 : Census 5 [64,192,448,960,136,200,392,456,216,344,472,504,410] := by
  apply step level4
  apply row_cons cells4_0 cells4_0_ok
  apply row_cons cells4_1 cells4_1_ok
  apply row_cons cells4_2 cells4_2_ok
  apply row_cons cells4_3 cells4_3_ok
  apply row_cons cells4_4 cells4_4_ok
  apply row_cons cells4_5 cells4_5_ok
  apply row_cons cells4_6 cells4_6_ok
  exact rows_nil


def parents5 : List ℕ := [7232,15424,3264,5312,7360,12480,13504,15552,28864,7616,11712,15808,16320,5256,7304,6344,7368,10440,14536,6536,7560,7624,14792,6488,7512,7640,7672]

def parents6 : List ℕ := [367680,728128,859200,990272,998464,429248,201920,234688,365760,464064,236736,367808,400576,498880,504000,505024,507072,933056,236992,499136,503232,507328,398472,464008,924808,399560,465096,466120,473288,466376]

def cells5_0 : Array ℕ := #[z0c,23283711,186262464,186262465,186205120,186205121,186262467,186261504,185689024,185689025,185803715,185802752,185287619,185286656,186262468,186261505,z0c,zj,169489345,zj,169432001,zj,169488384,zj,168915905,zj,169029632,zj,168513536,zj,169488385,zj]

theorem cells5_0_ok : scan (2^5) (fun m => test 5 64 m parents5 cells5_0[m]!) = true := by decide +kernel

def cells5_1 : Array ℕ := #[z0c,156902337,156895169,186261506,156830659,186261507,186254339,186261508,156307395,185802755,185795587,185802756,186261509,186261510,186254342,186261511,z0c,zj,zm,zj,144249856,zj,zm,zj,147919872,zj,zm,zj,186261512,zj,zm,zj]

theorem cells5_1_ok : scan (2^5) (fun m => test 5 192 m parents5 cells5_1[m]!) = true := by decide +kernel

def cells5_2 : Array ℕ := #[z0c,156901376,156894208,156901380,156829696,156844036,156779524,186261513,156307396,156327942,156263430,186261514,155740166,186204170,186139658,186261515,z0c,zj,zm,zj,zt,zj,zm,zj,147919873,zj,zm,zj,zt,zj,zm,zj]

theorem cells5_2_ok : scan (2^5) (fun m => test 5 448 m parents5 cells5_2[m]!) = true := by decide +kernel

def cells5_3 : Array ℕ := #[z0c,156901377,156894209,156901383,156829697,156844039,156779527,156901387,156306433,156327943,156263431,156442635,155740167,155926539,155403275,186261516,z0c,zj,zm,zj,zt,zj,zm,zj,364542,zj,zm,zj,zt,zj,zm,zj]

theorem cells5_3_ok : scan (2^5) (fun m => test 5 960 m parents5 cells5_3[m]!) = true := by decide +kernel

def cells5_4 : Array ℕ := #[149562304,18180035,47547331,34894851,186262466,186261517,182584333,186261518,118818755,zi,47453187,zi,184691725,zi,170025998,zi,148186051,18035715,zm,zm,181014541,173703182,zm,zm,147919875,zi,zm,zi,172133390,zi,zm,zi]

theorem cells5_4_ok : scan (2^5) (fun m => test 5 136 m parents5 cells5_4[m]!) = true := by decide +kernel

def cells5_5 : Array ℕ := #[149562305,5599232,34959363,5484548,156844045,9154574,186261519,186261520,118824963,zi,186261521,zi,147919887,zi,186261522,zi,148185088,zj,zm,zj,144285710,zj,zm,zj,147955716,zi,zm,zi,168456208,zi,zm,zi]

theorem cells5_5_ok : scan (2^5) (fun m => test 5 200 m parents5 cells5_5[m]!) = true := by decide +kernel

def cells5_6 : Array ℕ := #[149562307,135375877,149554189,156901391,149489677,156844047,186261523,186261524,147955717,zi,105951247,zi,109621263,zi,184691732,zi,149562308,135361542,zm,zm,zt,zt,zm,zm,147919878,zi,zm,zi,zt,zi,zm,zi]

theorem cells5_6_ok : scan (2^5) (fun m => test 5 392 m parents5 cells5_6[m]!) = true := by decide +kernel

def cells5_7 : Array ℕ := #[149561344,135375880,156901390,156901392,156844046,156844048,156901396,186261525,147955718,zi,155331602,zi,155274258,zi,186261526,zi,149561345,zj,zm,zj,zt,zj,zm,zj,147955719,zi,zm,zi,zt,zi,zm,zi]

theorem cells5_7_ok : scan (2^5) (fun m => test 5 456 m parents5 cells5_7[m]!) = true := by decide +kernel

def cells5_8 : Array ℕ := #[149561346,5606404,34966532,34966537,149489683,5534740,34894868,34894869,118824964,zi,zs,zi,118559764,zi,zs,zi,148185092,zj,zm,zj,147919892,zj,zm,zj,148185097,zi,zs,zi,147919893,zi,zs,zi]

theorem cells5_8_ok : scan (2^5) (fun m => test 5 216 m parents5 cells5_8[m]!) = true := by decide +kernel

def cells5_9 : Array ℕ := #[149561347,9276430,149554191,5599252,120129551,9276436,186261527,186261528,120143878,zi,zs,zi,120129554,zi,zs,zi,149561350,zj,149554194,zj,zt,zj,zt,zj,147955722,zi,zs,zi,zt,zi,zs,zi]

theorem cells5_9_ok : scan (2^5) (fun m => test 5 344 m parents5 cells5_9[m]!) = true := by decide +kernel

def cells5_10 : Array ℕ := #[149561348,149561360,149554192,34959381,149489684,156901400,156894232,186261529,120201226,zi,zs,zi,147919894,zi,zs,zi,149561351,zj,zm,zj,zt,zj,zm,zj,148185099,zi,zs,zi,zt,zi,zs,zi]

theorem cells5_10_ok : scan (2^5) (fun m => test 5 472 m parents5 cells5_10[m]!) = true := by decide +kernel

def cells5_11 : Array ℕ := #[149561353,149561365,149554197,149561369,149489685,149504025,149439513,186261530,120201227,zi,zs,zi,355326,zi,zs,zi,149561355,zj,zm,zj,zt,zj,zm,zj,149561356,zi,zs,zi,355326,zi,zs,zi]

theorem cells5_11_ok : scan (2^5) (fun m => test 5 504 m parents5 cells5_11[m]!) = true := by decide +kernel

def cells5_12 : Array ℕ := #[148185105,18695186,43876370,36005910,82117650,z0l,71666710,z0l,117778450,zi,zs,zi,109907990,z0l,zs,z0l,148185106,135089174,zm,zm,zt,z0l,zm,z0l,148185110,zi,zs,zi,zt,z0l,zs,z0l]

theorem cells5_12_ok : scan (2^5) (fun m => test 5 410 m parents5 cells5_12[m]!) = true := by decide +kernel

theorem level6 : Census 6 parents5 := by
  apply step level5
  apply row_cons cells5_0 cells5_0_ok
  apply row_cons cells5_1 cells5_1_ok
  apply row_cons cells5_2 cells5_2_ok
  apply row_cons cells5_3 cells5_3_ok
  apply row_cons cells5_4 cells5_4_ok
  apply row_cons cells5_5 cells5_5_ok
  apply row_cons cells5_6 cells5_6_ok
  apply row_cons cells5_7 cells5_7_ok
  apply row_cons cells5_8 cells5_8_ok
  apply row_cons cells5_9 cells5_9_ok
  apply row_cons cells5_10 cells5_10_ok
  apply row_cons cells5_11 cells5_11_ok
  apply row_cons cells5_12 cells5_12_ok
  exact rows_nil

def cells6_0 : Array ℕ := #[zh,27478015,219816896,219816897,219759552,219759553,219816899,1796875205,219243456,219243457,219358147,1796874240,218842051,1796816896,219816900,1796875216,zh,z3,203043777,z3,202986433,z3,1796874241,z3,147921857,z3,1796874242,z3,1796816898,z3,1796874243,z3,zh,zc,zf,zc,zg,zc,zf,zc,118604736,zc,zf,zc,zg,zc,zf,zc,zh,z3,zf,z3,zg,z3,zf,z3,147921857,z3,zf,z3,zg,z3,zf,z3]

theorem cells6_0_ok : scan (2^6) (fun m => test 6 7232 m parents6 cells6_0[m]!) = true := by decide +kernel

def cells6_1 : Array ℕ := #[zh,27478015,219816896,219816897,219759552,219759553,219816899,1561994192,219243456,219243457,219358147,1561535440,218842051,1561019344,219816900,1796875217,zh,z3,203043777,z3,202986433,z3,1545220099,z3,202470337,z3,1544761347,z3,1544245251,z3,1796874244,z3,zh,zc,zf,zc,zg,zc,zf,zc,zq,zc,zf,zc,zg,zc,zf,zc,zh,z3,zf,z3,zg,z3,zf,z3,zq,z3,zf,z3,zg,z3,zf,z3]

theorem cells6_1_ok : scan (2^6) (fun m => test 6 15424 m parents6 cells6_1[m]!) = true := by decide +kernel

def cells6_2 : Array ℕ := #[zh,28077055,28077055,28077055,z1f,43883459,10329027,278764485,z1g,47553475,13999043,282434501,1796875208,1796874245,1796867077,1796875214,zh,z3,z9,z3,177806275,z3,z9,z3,181476291,z3,z9,z3,1645916165,z3,z9,z3,zh,zc,zf,zc,144251843,zc,zf,zc,147921859,zc,zf,zc,1645908997,zc,zf,zc,zh,z3,z9,z3,1486429125,z3,z9,z3,1490099141,z3,z9,z3,1645917134,z3,z9,z3]

theorem cells6_2_ok : scan (2^6) (fun m => test 6 3264 m parents6 cells6_2[m]!) = true := by decide +kernel

def cells6_3 : Array ℕ := #[zh,73315264,z0f,43947971,194579393,73315267,1796874246,1796874247,187838402,224610242,1796875206,1796874248,1767457734,1767456776,1796874249,1796875215,zh,z3,z9,z3,194579393,z3,z9,z3,181017539,z3,z9,z3,1796875219,z3,z9,z3,zh,zc,z0f,zc,zg,zc,zg,zc,147921859,zc,1767457747,zc,zg,zc,zg,zc,zh,z3,z9,z3,zg,z3,z9,z3,1490098176,z3,z9,z3,zg,z3,z9,z3]

theorem cells6_3_ok : scan (2^6) (fun m => test 6 5312 m parents6 cells6_3[m]!) = true := by decide +kernel

def cells6_4 : Array ℕ := #[zh,z1e,z0f,278828997,z1f,1561993223,1561986055,1796874250,z1g,1561534472,1561527304,1796874251,1796874252,1796875209,1796868041,1796874253,zh,z3,z9,z3,1486428161,z3,z9,z3,181476292,z3,z9,z3,1796875220,z3,z9,z3,zh,zc,zf,zc,zg,zc,zf,zc,147921859,zc,zf,zc,zg,zc,zf,zc,zh,z3,z9,z3,zg,z3,z9,z3,1490099152,z3,z9,z3,zg,z3,z9,z3]

theorem cells6_4_ok : scan (2^6) (fun m => test 6 7360 m parents6 cells6_4[m]!) = true := by decide +kernel

def cells6_5 : Array ℕ := #[zh,z1e,z0f,1561994184,193489857,1503216582,1503152070,1561993228,193482689,1502700486,1502635974,1561534476,1296591816,1296590860,1296132108,1796874254,zh,z3,z9,z3,80271297,z3,z9,z3,109631425,z3,z9,z3,1183365125,z3,z9,z3,zh,5952449,35312577,1377474565,zg,zg,zg,zg,zq,zq,zq,zq,zg,zg,zg,zg,zh,z3,z9,z3,zg,z3,z9,z3,zq,z3,z9,z3,zg,z3,z9,z3]

theorem cells6_5_ok : scan (2^6) (fun m => test 6 12480 m parents6 cells6_5[m]!) = true := by decide +kernel

def cells6_6 : Array ℕ := #[zh,z1e,z0f,1561993221,z1f,1503215624,1561986057,1561994185,z1g,1502699528,1561527305,1561535433,1267230732,1796875211,1796875213,1796874255,zh,z3,z9,z3,1486428162,z3,z9,z3,1490098178,z3,z9,z3,1267231700,z3,z9,z3,zh,zc,z0f,zc,zg,zc,zg,zc,zq,zc,zq,zc,zg,zc,zg,zc,zh,z3,z9,z3,zg,z3,z9,z3,zq,z3,z9,z3,zg,z3,z9,z3]

theorem cells6_6_ok : scan (2^6) (fun m => test 6 13504 m parents6 cells6_6[m]!) = true := by decide +kernel

def cells6_7 : Array ℕ := #[zh,z1e,z0f,1561994190,z1f,1561994191,1561987023,1561993229,z1g,1561535439,1561528271,1561534477,1561993230,1561993231,1561986063,1796874256,zh,z3,z9,z3,1486428163,z3,z9,z3,1490098179,z3,z9,z3,1796874257,z3,z9,z3,zh,zc,zf,zc,zg,zc,zf,zc,zq,zc,zf,zc,zg,zc,zf,zc,zh,z3,z9,z3,zg,z3,z9,z3,zq,z3,z9,z3,zg,z3,z9,z3]

theorem cells6_7_ok : scan (2^6) (fun m => test 6 15552 m parents6 cells6_7[m]!) = true := by decide +kernel

def cells6_8 : Array ℕ := #[zh,5952449,35312577,1377488901,80271297,1561994195,1561987027,1561994196,109631425,1561535443,1561528275,1561535444,1183372293,1296591828,1296133076,1561993233,zh,z3,z9,z3,80271297,z3,z9,z3,109631425,z3,z9,z3,1183373262,z3,z9,z3,zh,5952449,35312577,1377489870,zg,zg,zg,zg,zq,zq,zq,zq,zg,zg,zg,zg,439294,z3,z9,z3,zg,z3,z9,z3,zq,z3,z9,z3,zg,z3,z9,z3]

theorem cells6_8_ok : scan (2^6) (fun m => test 6 28864 m parents6 cells6_8[m]!) = true := by decide +kernel

def cells6_9 : Array ℕ := #[zh,1503273925,1503266757,1503272970,1503202245,1503215626,1503151114,1796874258,160501700,1502700491,1502635979,1796875207,1502112715,1796817863,1796753351,1796874259,zh,z3,z9,z3,zk,z3,z9,z3,181476292,z3,z9,z3,zk,z3,z9,z3,zh,zc,zf,zc,zg,zc,zf,zc,147921860,zc,zf,zc,zg,zc,zf,zc,zh,z3,z9,z3,zk,z3,z9,z3,1490099153,z3,z9,z3,zk,z3,z9,z3]

theorem cells6_9_ok : scan (2^6) (fun m => test 6 7616 m parents6 cells6_9[m]!) = true := by decide +kernel

def cells6_10 : Array ℕ := #[zh,1503272960,1503265792,1503272971,194579396,1503216585,1503152073,1561994183,160501700,1267819465,1267754953,1297294279,1502112717,1796875210,1796868042,1796874260,zh,z3,z9,z3,zk,z3,z9,z3,1267796995,z3,z9,z3,zk,z3,z9,z3,zh,zc,zf,zc,1503201283,zc,zf,zc,zq,zc,zf,zc,zq,zc,zf,zc,zh,z3,z9,z3,zk,z3,z9,z3,zq,z3,z9,z3,zk,z3,z9,z3]

theorem cells6_10_ok : scan (2^6) (fun m => test 6 11712 m parents6 cells6_10[m]!) = true := by decide +kernel

def cells6_11 : Array ℕ := #[zh,1503273936,1503266768,1503272973,1503202256,1503215629,1503151117,1561993235,160501700,1502699535,1502635023,1561993236,1502111759,1561935892,1561871380,1796874261,zh,z3,z9,z3,zk,z3,z9,z3,1490098180,z3,z9,z3,zk,z3,z9,z3,zh,zc,zf,zc,zg,zc,zf,zc,zq,zc,zf,zc,zg,zc,zf,zc,zh,z3,z9,z3,zk,z3,z9,z3,zq,z3,z9,z3,zk,z3,z9,z3]

theorem cells6_11_ok : scan (2^6) (fun m => test 6 15808 m parents6 cells6_11[m]!) = true := by decide +kernel

def cells6_12 : Array ℕ := #[zh,1503273937,1503266769,1503272976,1503202257,1503215632,1503151120,1503272981,1502678993,1502699536,1502635024,1502814229,1502111760,1502298133,1501774869,1796875218,zh,z3,z9,z3,zk,z3,z9,z3,430078,z3,z9,z3,zk,z3,z9,z3,zh,zc,zf,zc,zg,zc,zf,zc,zq,zc,zf,zc,zg,zc,zf,zc,zh,z3,z9,z3,zk,z3,z9,z3,430078,z3,z9,z3,zk,z3,z9,z3]

theorem cells6_12_ok : scan (2^6) (fun m => test 6 16320 m parents6 cells6_12[m]!) = true := by decide +kernel

def cells6_13 : Array ℕ := #[z1i,145962944,183780289,43833283,69625794,85895107,279173062,43825160,182634434,z8,451068870,z8,1796874262,z8,1796874263,z8,183583681,144299971,z9,z9,144292806,144291848,z9,z9,1490099142,z8,z9,z8,1784315927,z8,z9,z8,z1i,zc,47498179,zc,zg,zc,zg,zc,118884291,z8,1389631496,z8,zg,z8,zg,z8,147964867,zc,z9,zc,zg,zc,z9,zc,1490098184,z8,z9,z8,zg,z8,z9,z8]

theorem cells6_13_ok : scan (2^6) (fun m => test 6 5256 m parents6 cells6_13[m]!) = true := by decide +kernel

def cells6_14 : Array ℕ := #[z1i,45324225,11827137,279172096,71733186,43832328,279172104,279172107,118884291,z8,392578003,z8,1560423447,z8,1796875212,z8,148251587,157173715,z9,z9,1556746263,1793198028,z9,z9,1490098185,z8,z9,z8,1796874264,z8,z9,z8,z1i,zc,zf,zc,zg,zc,zf,zc,118884291,z8,zf,z8,zg,z8,zf,z8,148251587,zc,z9,zc,zg,zc,z9,zc,1490099151,z8,z9,z8,zg,z8,z9,z8]

theorem cells6_14_ok : scan (2^6) (fun m => test 6 7304 m parents6 cells6_14[m]!) = true := by decide +kernel

def cells6_15 : Array ℕ := #[z0g,45324225,11769795,10393540,544453574,73307145,43832332,43826121,993134534,z8,380018711,z8,1796874265,z8,1796874266,z8,183641027,z3,z9,z3,1257310231,z3,z9,z3,1490141196,z8,z9,z8,1616090138,z8,z9,z8,z0g,186303490,zf,zf,zg,zg,zf,zf,1461067785,z8,zf,z8,zg,z8,zf,z8,181806020,z3,z9,z3,zg,z3,z9,z3,1490099145,z8,z9,z8,zg,z8,z9,z8]

theorem cells6_15_ok : scan (2^6) (fun m => test 6 6344 m parents6 cells6_15[m]!) = true := by decide +kernel

def cells6_16 : Array ℕ := #[z0g,45324225,280204288,43947984,73307144,73308111,43833289,43832333,1461067784,z8,280276940,z8,1490098202,z8,1796874267,z8,1257381888,z3,z9,z3,1257311180,z3,z9,z3,1490142153,z8,z9,z8,1490098203,z8,z9,z8,z0g,zc,zf,zc,zg,zc,zf,zc,1461068751,z8,zf,z8,zg,z8,zf,z8,1490428880,z3,z9,z3,zg,z3,z9,z3,1490141197,z8,z9,z8,zg,z8,z9,z8]

theorem cells6_16_ok : scan (2^6) (fun m => test 6 7368 m parents6 cells6_16[m]!) = true := by decide +kernel

def cells6_17 : Array ℕ := #[z0g,186017729,118924225,290884609,1503215638,178504727,379961367,279760844,156633025,z8,840347649,z8,950584343,z8,379962316,z8,169226177,z3,z9,z3,1250020375,z3,z9,z3,1180046337,z8,z9,z8,950585292,z8,z9,z8,148251585,1347842049,zf,zf,1486471191,178505676,zf,zf,zq,z8,zf,z8,zq,z8,zf,z8,1490427905,z3,z9,z3,1486472140,z3,z9,z3,zq,z8,z9,z8,zq,z8,z9,z8]

theorem cells6_17_ok : scan (2^6) (fun m => test 6 10440 m parents6 cells6_17[m]!) = true := by decide +kernel

def cells6_18 : Array ℕ := #[z0g,187851778,292835283,1347670996,1503215639,1351340056,1561993242,1561993243,963659731,z8,380019660,z8,1544187930,z8,1796874268,z8,1244802050,z3,z9,z3,1486471192,z3,z9,z3,1490142164,z8,z9,z8,1183372315,z8,z9,z8,z0g,1347842051,zf,zf,zg,zg,zf,zf,zq,z8,zf,z8,zg,z8,zf,z8,1490427907,z3,z9,z3,zg,z3,z9,z3,zq,z8,z9,z8,zg,z8,z9,z8]

theorem cells6_18_ok : scan (2^6) (fun m => test 6 14536 m parents6 cells6_18[m]!) = true := by decide +kernel

def cells6_19 : Array ℕ := #[z1h,187910088,83198915,43954188,49644483,73314316,49644484,573340619,993019848,z8,847687692,z8,877047820,z8,585898955,z8,183641027,157172748,z9,z9,zk,zk,z9,z9,960906252,z8,z9,z8,zk,z8,z9,z8,z1h,186532876,zf,zf,zg,zg,zf,zf,990266380,z8,zf,z8,zg,z8,zf,z8,150086596,1477540811,z9,z9,zk,zk,z9,z9,1490099147,z8,z9,z8,zk,z8,z9,z8]

theorem cells6_19_ok : scan (2^6) (fun m => test 6 6536 m parents6 cells6_19[m]!) = true := by decide +kernel

def cells6_20 : Array ℕ := #[z1h,74683397,280204296,43947977,544445448,73308105,573863883,73193415,993018892,z8,1501703194,z8,1501645850,z8,585941020,z8,150086596,157173716,z9,z9,zk,zk,z9,z9,1490099149,z8,z9,z8,zk,z8,z9,z8,z1h,zc,zf,zc,zg,zc,zf,zc,1490141198,z8,zf,z8,zg,z8,zf,z8,150086596,zc,z9,zc,zk,zc,z9,zc,1490098191,z8,z9,z8,zk,z8,z9,z8]

theorem cells6_20_ok : scan (2^6) (fun m => test 6 7560 m parents6 cells6_20[m]!) = true := by decide +kernel

def cells6_21 : Array ℕ := #[1492263877,74691534,280211467,43954189,544452619,73314317,73315271,73314323,1490142155,z8,1501703196,z8,1501645852,z8,1796874269,z8,1257382864,z3,z9,z3,zk,z3,z9,z3,1255260175,z8,z9,z8,zk,z8,z9,z8,1492263888,zc,zf,zc,zg,zc,zf,zc,1490141199,z8,zf,z8,zg,z8,zf,z8,1492263889,z3,z9,z3,zk,z3,z9,z3,1490141200,z8,z9,z8,zk,z8,z9,z8]

theorem cells6_21_ok : scan (2^6) (fun m => test 6 7624 m parents6 cells6_21[m]!) = true := by decide +kernel

def cells6_22 : Array ℕ := #[1492262913,187910100,1503273932,1503272987,1503216588,1503215643,585539612,1561993245,963659732,z8,1266822171,z8,1266764827,z8,1296182301,z8,1244802051,z3,z9,z3,zk,z3,z9,z3,1490141201,z8,z9,z8,zk,z8,z9,z8,1492262915,1242680337,zf,zf,zg,zg,zf,zf,zq,z8,zf,z8,zg,z8,zf,z8,1492262916,z3,z9,z3,zk,z3,z9,z3,zq,z8,z9,z8,zk,z8,z9,z8]

theorem cells6_22_ok : scan (2^6) (fun m => test 6 14792 m parents6 cells6_22[m]!) = true := by decide +kernel

def cells6_23 : Array ℕ := #[1492262918,74740745,339046409,280212429,573934601,544518093,573935565,573340618,993069065,z8,zp,z8,877047832,z8,zp,z8,1257374729,z3,1116122136,z3,zk,z3,zk,z3,1198540749,z8,zp,z8,zk,z8,zp,z8,1492262921,1351519256,zf,zf,zg,zg,zf,zf,1462846413,z8,zp,z8,zg,z8,zp,z8,1492263885,z3,zf,z3,zk,z3,zf,z3,1490099146,z8,zp,z8,zk,z8,zp,z8]

theorem cells6_23_ok : scan (2^6) (fun m => test 6 6488 m parents6 cells6_23[m]!) = true := by decide +kernel

def cells6_24 : Array ℕ := #[1492262919,74741711,280205257,45323279,544503753,74740751,573863882,73651220,993084361,z8,zp,z8,993069083,z8,zp,z8,1257382857,z3,1257374747,z3,zk,z3,zk,z3,1198662602,z8,zp,z8,zk,z8,zp,z8,1492263887,zc,zf,zc,zg,zc,zf,zc,1462845455,z8,zp,z8,zg,z8,zp,z8,1492262927,z3,zf,z3,zk,z3,zf,z3,1490141204,z8,zp,z8,zk,z8,zp,z8]

theorem cells6_24_ok : scan (2^6) (fun m => test 6 7512 m parents6 cells6_24[m]!) = true := by decide +kernel

def cells6_25 : Array ℕ := #[1492262922,45330445,280211469,280211472,573813703,74690580,338931732,278835221,993141703,z8,zp,z8,993069085,z8,zp,z8,1257381901,z3,z9,z3,zk,z3,z9,z3,1198661652,z8,zp,z8,zk,z8,zp,z8,1492262925,zc,zf,zc,zg,zc,zf,zc,1462902804,z8,zp,z8,zg,z8,zp,z8,1492262928,z3,z9,z3,zk,z3,z9,z3,1490427925,z8,zp,z8,zk,z8,zp,z8]

theorem cells6_25_ok : scan (2^6) (fun m => test 6 7640 m parents6 cells6_25[m]!) = true := by decide +kernel

def cells6_26 : Array ℕ := #[1492262930,74812435,339053587,280333333,573934611,544574485,573934613,573935570,993140755,z8,zp,z8,420862,z8,zp,z8,1257381907,z3,z9,z3,zk,z3,z9,z3,1198661653,z8,zp,z8,420862,z8,zp,z8,1492262931,zc,zf,zc,zg,zc,zf,zc,1462902805,z8,zp,z8,420862,z8,zp,z8,1492262933,z3,z9,z3,zk,z3,z9,z3,1492263890,z8,zp,z8,420862,z8,zp,z8]

theorem cells6_26_ok : scan (2^6) (fun m => test 6 7672 m parents6 cells6_26[m]!) = true := by decide +kernel

theorem level7 : Census 7 parents6 := by
  apply step level6
  apply row_cons cells6_0 cells6_0_ok
  apply row_cons cells6_1 cells6_1_ok
  apply row_cons cells6_2 cells6_2_ok
  apply row_cons cells6_3 cells6_3_ok
  apply row_cons cells6_4 cells6_4_ok
  apply row_cons cells6_5 cells6_5_ok
  apply row_cons cells6_6 cells6_6_ok
  apply row_cons cells6_7 cells6_7_ok
  apply row_cons cells6_8 cells6_8_ok
  apply row_cons cells6_9 cells6_9_ok
  apply row_cons cells6_10 cells6_10_ok
  apply row_cons cells6_11 cells6_11_ok
  apply row_cons cells6_12 cells6_12_ok
  apply row_cons cells6_13 cells6_13_ok
  apply row_cons cells6_14 cells6_14_ok
  apply row_cons cells6_15 cells6_15_ok
  apply row_cons cells6_16 cells6_16_ok
  apply row_cons cells6_17 cells6_17_ok
  apply row_cons cells6_18 cells6_18_ok
  apply row_cons cells6_19 cells6_19_ok
  apply row_cons cells6_20 cells6_20_ok
  apply row_cons cells6_21 cells6_21_ok
  apply row_cons cells6_22 cells6_22_ok
  apply row_cons cells6_23 cells6_23_ok
  apply row_cons cells6_24 cells6_24_ok
  apply row_cons cells6_25 cells6_25_ok
  apply row_cons cells6_26 cells6_26_ok
  exact rows_nil

def cells7_0 : Array ℕ := #[z5,zz,z0n,111663040,z0i,48741313,z0w,z0v,z1a,44554177,z0z,z0k,z0p,2103059402,z0m,111591375,z5,z0,z1b,z0,144252865,z0,1809336265,z0,147922881,z0,1573939145,z0,1808296909,z0,2103052234,z0,z5,z2,z7,z2,z6,z2,z7,z2,164696000,z2,z7,z2,z6,z2,z7,z2,z5,z0,z7,z0,z6,z0,z7,z0,147922881,z0,z7,z0,z6,z0,z7,z0,z5,zd,za,zd,165219264,zd,za,zd,ze,zd,za,zd,ze,zd,za,zd,z5,z0,za,z0,144252865,z0,za,z0,ze,z0,za,z0,ze,z0,za,z0,z5,z2,z7,z2,z6,z2,z7,z2,ze,z2,z7,z2,z6,z2,z7,z2,z5,z0,z7,z0,z6,z0,z7,z0,ze,z0,z7,z0,z6,z0,z7,z0]

theorem cells7_0_ok : scan (2^7) (fun m => test 7 367680 m [] cells7_0[m]!) = true := by decide +kernel

def cells7_1 : Array ℕ := #[z5,zz,z0n,z0x,z0i,z0y,157270977,2065310661,z1a,z0o,z0z,2073577417,z0p,2073570249,z0m,284554188,z5,z0,z1b,z0,z1c,z0,2082091973,z0,z0q,z0,2103199689,z0,2103192521,z0,418309068,z0,z5,z2,z7,z2,z6,z2,z7,z2,101839808,z2,z7,z2,z6,z2,z7,z2,z5,z0,z7,z0,z6,z0,z7,z0,z0q,z0,z7,z0,z6,z0,z7,z0,z5,zz,za,za,zb,zb,za,za,118612928,z0o,za,za,zb,zb,za,za,zv,z0,za,z0,zb,z0,za,z0,zv,z0,za,z0,zb,z0,za,z0,z5,z2,z7,z2,z6,z2,z7,z2,118612928,z2,z7,z2,z6,z2,z7,z2,zv,z0,z7,z0,z6,z0,z7,z0,zv,z0,z7,z0,z6,z0,z7,z0]

theorem cells7_1_ok : scan (2^7) (fun m => test 7 728128 m [] cells7_1[m]!) = true := by decide +kernel

def cells7_2 : Array ℕ := #[z5,zz,z0n,z0x,z0i,z0y,z0w,2065310661,236024768,z0o,236139459,1603299273,z0p,2073061325,z0m,1868777417,z5,z0,236139457,z0,z1c,z0,1868318665,z0,z0q,z0,2081633221,z0,2103199693,z0,1602381769,z0,z5,z2,z7,z2,z6,z2,z7,z2,30511040,z2,z7,z2,z6,z2,z7,z2,z5,z0,z7,z0,z6,z0,z7,z0,105970625,z0,z7,z0,z6,z0,z7,z0,z5,zz,za,za,z0i,73201601,za,za,ze,ze,za,za,ze,ze,za,za,zv,z0,za,z0,zv,z0,za,z0,ze,z0,za,z0,ze,z0,za,z0,z5,z2,z7,z2,z6,z2,z7,z2,ze,z2,z7,z2,z6,z2,z7,z2,zv,z0,z7,z0,z6,z0,z7,z0,ze,z0,z7,z0,z6,z0,z7,z0]

theorem cells7_2_ok : scan (2^7) (fun m => test 7 859200 m [] cells7_2[m]!) = true := by decide +kernel

def cells7_3 : Array ℕ := #[z5,zz,z0n,z0x,z0i,z0y,z0w,2065310661,z1a,z0o,z0z,1868171210,z0p,1868106698,z0m,2065310672,z5,z0,z1b,z0,z1c,z0,418366412,z0,147922881,z0,1573021641,z0,1572957129,z0,1602439111,z0,z5,z2,z7,z2,z6,z2,z7,z2,118612928,z2,z7,z2,z6,z2,z7,z2,z5,z0,z7,z0,z6,z0,z7,z0,z0q,z0,z7,z0,z6,z0,z7,z0,z5,zz,za,za,zb,zb,za,za,ze,ze,za,za,zb,zb,za,za,zv,z0,za,z0,zb,z0,za,z0,ze,z0,za,z0,zb,z0,za,z0,z5,z2,z7,z2,z6,z2,z7,z2,ze,z2,z7,z2,z6,z2,z7,z2,zv,z0,z7,z0,z6,z0,z7,z0,ze,z0,z7,z0,z6,z0,z7,z0]

theorem cells7_3_ok : scan (2^7) (fun m => test 7 990272 m [] cells7_3[m]!) = true := by decide +kernel

def cells7_4 : Array ℕ := #[z5,zz,z0n,z0x,z0i,z0y,z0w,1595548624,z1a,z0o,z0z,1595089872,z0p,1594573776,z0m,2065310673,z5,z0,z1b,z0,z1c,z0,1847210960,z0,z0q,z0,1846752208,z0,1846236112,z0,2082091985,z0,z5,z2,z7,z2,z6,z2,z7,z2,zo,z2,z7,z2,z6,z2,z7,z2,z5,z0,z7,z0,z6,z0,z7,z0,zo,z0,z7,z0,z6,z0,z7,z0,z5,zz,za,za,zb,zb,za,za,ze,ze,za,za,zb,zb,za,za,zv,z0,za,z0,zb,z0,za,z0,ze,z0,za,z0,zb,z0,za,z0,z5,z2,z7,z2,z6,z2,z7,z2,zo,z2,z7,z2,z6,z2,z7,z2,zv,z0,z7,z0,z6,z0,z7,z0,zo,z0,z7,z0,z6,z0,z7,z0]

theorem cells7_4_ok : scan (2^7) (fun m => test 7 998464 m [] cells7_4[m]!) = true := by decide +kernel

def cells7_5 : Array ℕ := #[z5,32271359,32271359,32271359,82639809,82639809,82639809,82639809,z1k,z1k,z1k,z1k,2065310664,380435400,2098865101,2065310670,z5,z0,z1,z0,177807299,z0,z1,z0,181477315,z0,z1,z0,1304980436,z0,z1,z0,z5,z2,z7,z2,144252867,z2,z7,z2,zy,z2,z7,z2,1573415892,z2,z7,z2,z5,z0,z1,z0,1486430149,z0,z1,z0,1490100165,z0,z1,z0,1914352590,z0,z1,z0,z5,zd,32271359,zd,zb,zd,zb,zd,ze,zd,ze,zd,zb,zd,zb,zd,z5,z0,z1,z0,zb,z0,z1,z0,ze,z0,z1,z0,zb,z0,z1,z0,z5,z2,z7,z2,zb,z2,z7,z2,ze,z2,z7,z2,zb,z2,z7,z2,z5,z0,z1,z0,zb,z0,z1,z0,ze,z0,z1,z0,zb,z0,z1,z0]

theorem cells7_5_ok : scan (2^7) (fun m => test 7 429248 m [] cells7_5[m]!) = true := by decide +kernel

def cells7_6 : Array ℕ := #[z5,zl,zl,zl,zl,zl,zl,zl,z1d,73244610,69115842,82231235,35569602,49192899,16097219,573939658,z5,z0,z1,z0,35641280,z0,z1,z0,223944642,z0,z1,z0,262874050,z0,z1,z0,z5,z2,69194688,z2,z6,z2,z6,z2,219815874,z2,262357954,z2,z6,z2,z6,z2,z5,z0,z1,z0,z6,z0,z1,z0,214056899,z0,z1,z0,z6,z0,z1,z0,z5,73380800,za,za,zb,zb,za,za,186269634,258164674,za,za,zb,zb,za,za,z5,z0,z1,z0,zb,z0,z1,z0,z0s,z0,z1,z0,zb,z0,z1,z0,z5,z2,za,z2,z6,z2,za,z2,zy,z2,za,z2,z6,z2,za,z2,z5,z0,z1,z0,z6,z0,z1,z0,1796284362,z0,z1,z0,z6,z0,z1,z0]

theorem cells7_6_ok : scan (2^7) (fun m => test 7 201920 m [] cells7_6[m]!) = true := by decide +kernel

def cells7_7 : Array ℕ := #[z5,zl,zl,zl,zl,zl,zl,zl,z1d,73244610,82173891,82173891,49078211,49078211,15523780,2065310671,z5,z0,z1,z0,z0d,z0,z1,z0,z0s,z0,z1,z0,2065310675,z0,z1,z0,z5,z2,zu,z2,z6,z2,z6,z2,zy,z2,2035893203,z2,z6,z2,z6,z2,z5,z0,z1,z0,z6,z0,z1,z0,215031748,z0,z1,z0,z6,z0,z1,z0,z5,zd,za,zd,zb,zd,za,zd,186269634,zd,za,zd,zb,zd,za,zd,z5,z0,z1,z0,zb,z0,z1,z0,z0s,z0,z1,z0,zb,z0,z1,z0,z5,z2,za,z2,z6,z2,za,z2,zy,z2,za,z2,z6,z2,za,z2,z5,z0,z1,z0,z6,z0,z1,z0,1952291791,z0,z1,z0,z6,z0,z1,z0]

theorem cells7_7_ok : scan (2^7) (fun m => test 7 234688 m [] cells7_7[m]!) = true := by decide +kernel

def cells7_8 : Array ℕ := #[z5,83672000,83672000,83672000,z0d,50174913,z0v,82181059,z1d,106403778,z0k,z0k,2035893190,585956294,2098399177,2065310671,z5,z0,z1,z0,z0d,z0,z1,z0,z0s,z0,z1,z0,1299779532,z0,z1,z0,z5,z2,164825025,z2,z6,z2,z6,z2,z0e,z2,1506830291,z2,z6,z2,z6,z2,z5,z0,z1,z0,z6,z0,z1,z0,1503077321,z0,z1,z0,z6,z0,z1,z0,z5,zd,za,zd,z0d,zd,za,zd,ze,zd,za,zd,ze,zd,za,zd,z5,z0,z1,z0,z0d,z0,z1,z0,ze,z0,z1,z0,ze,z0,z1,z0,z5,z2,za,z2,z6,z2,za,z2,ze,z2,za,z2,z6,z2,za,z2,z5,z0,z1,z0,z6,z0,z1,z0,ze,z0,z1,z0,z6,z0,z1,z0]

theorem cells7_8_ok : scan (2^7) (fun m => test 7 365760 m [] cells7_8[m]!) = true := by decide +kernel

def cells7_9 : Array ℕ := #[z5,188434368,zu,z0b,z0d,50174913,16620483,15530948,z1d,258164674,1595082694,1863518153,1330318278,1867189193,2098857931,49078217,z5,z0,z1,z0,z0d,z0,z1,z0,z0s,z0,z1,z0,2103658444,z0,z1,z0,z5,z2,zu,z2,z6,z2,z6,z2,zy,z2,2099981260,z2,z6,z2,z6,z2,z5,z0,z1,z0,z6,z0,z1,z0,1502037965,z0,z1,z0,z6,z0,z1,z0,z5,73380800,za,za,zb,zb,za,za,ze,ze,za,za,zb,zb,za,za,z5,z0,z1,z0,zb,z0,z1,z0,ze,z0,z1,z0,zb,z0,z1,z0,z5,z2,za,z2,z6,z2,za,z2,ze,z2,za,z2,z6,z2,za,z2,z5,z0,z1,z0,z6,z0,z1,z0,ze,z0,z1,z0,z6,z0,z1,z0]

theorem cells7_9_ok : scan (2^7) (fun m => test 7 464064 m [] cells7_9[m]!) = true := by decide +kernel

def cells7_10 : Array ℕ := #[z5,zl,zl,zl,zl,zl,zl,zl,z0e,82231235,82231235,82231235,15122372,48676804,15122372,82231248,z5,z0,z1,z0,1809386437,z0,z1,z0,z0r,z0,z1,z0,1808296907,z0,z1,z0,z5,z2,z7,z2,z6,z2,z7,z2,zy,z2,z7,z2,z6,z2,z7,z2,z5,z0,z1,z0,z6,z0,z1,z0,215031748,z0,z1,z0,z6,z0,z1,z0,z5,zd,za,zd,zb,zd,za,zd,zy,zd,za,zd,zb,zd,za,zd,z5,z0,z1,z0,zb,z0,z1,z0,z0r,z0,z1,z0,zb,z0,z1,z0,z5,z2,z7,z2,z6,z2,z7,z2,zy,z2,z7,z2,z6,z2,z7,z2,z5,z0,z1,z0,z6,z0,z1,z0,1490100176,z0,z1,z0,z6,z0,z1,z0]

theorem cells7_10_ok : scan (2^7) (fun m => test 7 236736 m [] cells7_10[m]!) = true := by decide +kernel

def cells7_11 : Array ℕ := #[z5,113039296,113039296,113039296,z0t,z0v,z0v,z0v,z0e,z0k,z0k,z0k,279377867,2065310665,2065303497,111591375,z5,z0,z1,z0,232328132,z0,z1,z0,198250436,z0,z1,z0,1808296909,z0,z1,z0,z5,z2,z7,z2,z6,z2,z7,z2,z0e,z2,z7,z2,z6,z2,z7,z2,z5,z0,z1,z0,z6,z0,z1,z0,246722508,z0,z1,z0,z6,z0,z1,z0,z5,zd,za,zd,z0t,zd,za,zd,ze,zd,za,zd,ze,zd,za,zd,z5,z0,z1,z0,250399692,z0,z1,z0,ze,z0,z1,z0,ze,z0,z1,z0,z5,z2,z7,z2,z6,z2,z7,z2,ze,z2,z7,z2,z6,z2,z7,z2,z5,z0,z1,z0,z6,z0,z1,z0,ze,z0,z1,z0,z6,z0,z1,z0]

theorem cells7_11_ok : scan (2^7) (fun m => test 7 367808 m [] cells7_11[m]!) = true := by decide +kernel

def cells7_12 : Array ℕ := #[z5,z0b,z0b,z0b,231238593,50117571,16563139,15186884,231231425,1775330246,1775265734,279435211,1334340552,2065310665,2065303497,573896647,z5,z0,z1,z0,231238593,z0,z1,z0,109640641,z0,z1,z0,2065310676,z0,z1,z0,z5,z2,z7,z2,z6,z2,z7,z2,231231425,z2,z7,z2,z6,z2,z7,z2,z5,z0,z1,z0,z6,z0,z1,z0,109640641,z0,z1,z0,z6,z0,z1,z0,z5,z0j,zu,278722501,zb,zb,zb,zb,ze,ze,ze,ze,zb,zb,zb,zb,z5,z0,z1,z0,zb,z0,z1,z0,ze,z0,z1,z0,zb,z0,z1,z0,z5,z2,z7,z2,z6,z2,z7,z2,ze,z2,z7,z2,z6,z2,z7,z2,z5,z0,z1,z0,z6,z0,z1,z0,ze,z0,z1,z0,z6,z0,z1,z0]

theorem cells7_12_ok : scan (2^7) (fun m => test 7 400576 m [] cells7_12[m]!) = true := by decide +kernel

def cells7_13 : Array ℕ := #[z5,z0j,zu,z0b,z0t,1863984079,1863976911,82295760,z0e,1863525327,1863518159,111655887,574412743,2065310665,2065303497,16829260757,z5,z0,z1,z0,82173900,z0,z1,z0,z0r,z0,z1,z0,2065310676,z0,z1,z0,z5,z2,z7,z2,z6,z2,z7,z2,zy,z2,z7,z2,z6,z2,z7,z2,z5,z0,z1,z0,z6,z0,z1,z0,1490100176,z0,z1,z0,z6,z0,z1,z0,z5,zd,za,zd,zb,zd,za,zd,ze,zd,za,zd,zb,zd,za,zd,z5,z0,z1,z0,zb,z0,z1,z0,ze,z0,z1,z0,zb,z0,z1,z0,z5,z2,z7,z2,z6,z2,z7,z2,ze,z2,z7,z2,z6,z2,z7,z2,z5,z0,z1,z0,z6,z0,z1,z0,ze,z0,z1,z0,z6,z0,z1,z0]

theorem cells7_13_ok : scan (2^7) (fun m => test 7 498880 m [] cells7_13[m]!) = true := by decide +kernel

def cells7_14 : Array ℕ := #[z5,z0j,zu,1595548616,197684161,1507410886,1507346374,573366215,197676993,1506894790,1506830278,841801671,1330146248,111534023,379969479,573373383,z5,z0,z1,z0,80279489,z0,z1,z0,109639617,z0,z1,z0,1808296910,z0,z1,z0,z5,5960641,35320769,1775903694,z6,z6,z6,z6,zo,zo,zo,zo,z6,z6,z6,z6,z5,z0,z1,z0,z6,z0,z1,z0,zo,z0,z1,z0,z6,z0,z1,z0,z5,zd,za,zd,zb,zd,za,zd,ze,zd,za,zd,zb,zd,za,zd,z5,z0,z1,z0,zb,z0,z1,z0,ze,z0,z1,z0,zb,z0,z1,z0,z5,zd,za,zd,z6,zd,za,zd,zo,zd,za,zd,z6,zd,za,zd,z5,z0,z1,z0,z6,z0,z1,z0,zo,z0,z1,z0,z6,z0,z1,z0]

theorem cells7_14_ok : scan (2^7) (fun m => test 7 504000 m [] cells7_14[m]!) = true := by decide +kernel

def cells7_15 : Array ℕ := #[z5,z0j,zu,1863984078,z0t,1775846351,284998601,1595548617,z0e,1775330255,280804297,1595089865,111663047,2065310667,111663047,379976647,z5,z0,z1,z0,1299801033,z0,z1,z0,1299792841,z0,z1,z0,1271426004,z0,z1,z0,z5,z2,zu,z2,z6,z2,z6,z2,zo,z2,zo,z2,z6,z2,z6,z2,z5,z0,z1,z0,z6,z0,z1,z0,zo,z0,z1,z0,z6,z0,z1,z0,z5,zd,za,zd,zb,zd,za,zd,ze,zd,za,zd,zb,zd,za,zd,z5,z0,z1,z0,zb,z0,z1,z0,ze,z0,z1,z0,zb,z0,z1,z0,z5,z2,za,z2,z6,z2,za,z2,zo,z2,za,z2,z6,z2,za,z2,z5,z0,z1,z0,z6,z0,z1,z0,zo,z0,z1,z0,z6,z0,z1,z0]

theorem cells7_15_ok : scan (2^7) (fun m => test 7 505024 m [] cells7_15[m]!) = true := by decide +kernel

def cells7_16 : Array ℕ := #[z5,z0j,zu,1595548622,z0t,1595548623,1595541455,14480450517,z0e,1595089871,1595082703,14479991765,574412743,380098503,111663047,2103059410,z5,z0,z1,z0,1299915719,z0,z1,z0,1299850183,z0,z1,z0,16829260760,z0,z1,z0,z5,z2,z7,z2,z6,z2,z7,z2,zo,z2,z7,z2,z6,z2,z7,z2,z5,z0,z1,z0,z6,z0,z1,z0,zo,z0,z1,z0,z6,z0,z1,z0,z5,zd,za,zd,zb,zd,za,zd,ze,zd,za,zd,zb,zd,za,zd,z5,z0,z1,z0,zb,z0,z1,z0,ze,z0,z1,z0,zb,z0,z1,z0,z5,z2,z7,z2,z6,z2,z7,z2,zo,z2,z7,z2,z6,z2,z7,z2,z5,z0,z1,z0,z6,z0,z1,z0,zo,z0,z1,z0,z6,z0,z1,z0]

theorem cells7_16_ok : scan (2^7) (fun m => test 7 507072 m [] cells7_16[m]!) = true := by decide +kernel

def cells7_17 : Array ℕ := #[z5,5960641,35320769,1595548622,80280513,1274089420,1274032076,1863984084,109640641,1274088396,1274031052,1863525332,1602776014,1334340564,1333881812,14950212568,z5,z0,z1,z0,231238593,z0,z1,z0,231231425,z0,z1,z0,1183382478,z0,z1,z0,z5,z2,z7,z2,z6,z2,z7,z2,zo,z2,z7,z2,z6,z2,z7,z2,z5,z0,z1,z0,z6,z0,z1,z0,zo,z0,z1,z0,z6,z0,z1,z0,z5,z0j,zu,1595548622,zb,zb,zb,zb,ze,ze,ze,ze,zb,zb,zb,zb,zv,z0,z1,z0,zb,z0,z1,z0,ze,z0,z1,z0,zb,z0,z1,z0,z5,z2,z7,z2,z6,z2,z7,z2,zo,z2,z7,z2,z6,z2,z7,z2,zv,z0,z1,z0,z6,z0,z1,z0,zo,z0,z1,z0,z6,z0,z1,z0]

theorem cells7_17_ok : scan (2^7) (fun m => test 7 933056 m [] cells7_17[m]!) = true := by decide +kernel

def cells7_18 : Array ℕ := #[z5,zl,zl,zl,zl,zl,zl,zl,z0u,49651652,16097220,83206084,16097220,49651652,16097220,284532689,z5,z0,z1,z0,zn,z0,z1,z0,z0r,z0,z1,z0,zn,z0,z1,z0,z5,z2,z7,z2,z6,z2,z7,z2,147922884,z2,z7,z2,z6,z2,z7,z2,z5,z0,z1,z0,zn,z0,z1,z0,215031748,z0,z1,z0,zn,z0,z1,z0,z5,zd,za,zd,zb,zd,za,zd,147922884,zd,za,zd,zb,zd,za,zd,z5,z0,z1,z0,zn,z0,z1,z0,z0r,z0,z1,z0,zn,z0,z1,z0,z5,z2,z7,z2,z6,z2,z7,z2,147922884,z2,z7,z2,z6,z2,z7,z2,z5,z0,z1,z0,zn,z0,z1,z0,1490100177,z0,z1,z0,zn,z0,z1,z0]

theorem cells7_18_ok : scan (2^7) (fun m => test 7 236992 m [] cells7_18[m]!) = true := by decide +kernel

def cells7_19 : Array ℕ := #[z5,1507468229,1507461061,83729360,1507396549,50174928,285055952,285055953,z0u,1506894795,1506830283,2065310663,1506307019,2065253319,2065188807,573373394,z5,z0,z1,z0,zn,z0,z1,z0,198250436,z0,z1,z0,zn,z0,z1,z0,z5,z2,z7,z2,z6,z2,z7,z2,z0u,z2,z7,z2,z6,z2,z7,z2,z5,z0,z1,z0,zn,z0,z1,z0,1490100177,z0,z1,z0,zn,z0,z1,z0,z5,zd,za,zd,zb,zd,za,zd,ze,zd,za,zd,zb,zd,za,zd,z5,z0,z1,z0,zn,z0,z1,z0,ze,z0,z1,z0,zn,z0,z1,z0,z5,z2,z7,z2,z6,z2,z7,z2,ze,z2,z7,z2,z6,z2,z7,z2,z5,z0,z1,z0,zn,z0,z1,z0,ze,z0,z1,z0,zn,z0,z1,z0]

theorem cells7_19_ok : scan (2^7) (fun m => test 7 499136 m [] cells7_19[m]!) = true := by decide +kernel

def cells7_20 : Array ℕ := #[z5,113089487,381524943,113089487,198773700,1507410889,1507346377,1595548615,z0u,1272013769,1271949257,1330848711,574477255,2065310666,2065303498,16829260758,z5,z0,z1,z0,zn,z0,z1,z0,1808863184,z0,z1,z0,zn,z0,z1,z0,z5,z2,z7,z2,1775832016,z2,z7,z2,zo,z2,z7,z2,zo,z2,z7,z2,z5,z0,z1,z0,zn,z0,z1,z0,zo,z0,z1,z0,zn,z0,z1,z0,z5,zd,za,zd,zb,zd,za,zd,ze,zd,za,zd,zb,zd,za,zd,z5,z0,z1,z0,zn,z0,z1,z0,ze,z0,z1,z0,zn,z0,z1,z0,z5,z2,z7,z2,zb,z2,z7,z2,zo,z2,z7,z2,zb,z2,z7,z2,z5,z0,z1,z0,zn,z0,z1,z0,zo,z0,z1,z0,zn,z0,z1,z0]

theorem cells7_20_ok : scan (2^7) (fun m => test 7 503232 m [] cells7_20[m]!) = true := by decide +kernel

def cells7_21 : Array ℕ := #[z5,1507468240,1507461072,14392370133,1507396560,14392312789,14392248277,574412754,z0u,880596935,876402631,14480450518,842848199,14480393174,14480328662,2103059410,z5,z0,z1,z0,zn,z0,z1,z0,1808863185,z0,z1,z0,zn,z0,z1,z0,z5,z2,z7,z2,z6,z2,z7,z2,zo,z2,z7,z2,z6,z2,z7,z2,z5,z0,z1,z0,zn,z0,z1,z0,zo,z0,z1,z0,zn,z0,z1,z0,z5,zd,za,zd,zb,zd,za,zd,ze,zd,za,zd,zb,zd,za,zd,z5,z0,z1,z0,zn,z0,z1,z0,ze,z0,z1,z0,zn,z0,z1,z0,z5,z2,z7,z2,z6,z2,z7,z2,zo,z2,z7,z2,z6,z2,z7,z2,z5,z0,z1,z0,zn,z0,z1,z0,zo,z0,z1,z0,zn,z0,z1,z0]

theorem cells7_21_ok : scan (2^7) (fun m => test 7 507328 m [] cells7_21[m]!) = true := by decide +kernel

def cells7_22 : Array ℕ := #[zx,159067072,184304577,224881601,159261632,163393472,124240833,61665219,163064768,z4,195496897,z4,138295232,z4,37025731,z4,184107969,223308737,z1,z1,122667969,162131907,z1,z1,193924033,z4,z1,z4,137492419,z4,z1,z4,138031040,z2,203902913,z2,z6,z2,z6,z2,146291648,z4,42269635,z4,z6,z4,z6,z4,202330049,z2,z1,z2,z6,z2,z1,z2,142736323,z4,z1,z4,z6,z4,z1,z4,zx,146487232,182928321,43841475,zb,zb,zb,zb,ze,z4,ze,z4,zb,z4,zb,z4,181355457,144308163,z1,z1,zb,zb,z1,z1,ze,z4,z1,z4,zb,z4,z1,z4,zx,z2,47506371,z2,z6,z2,z6,z2,ze,z4,ze,z4,z6,z4,z6,z4,147973059,z2,z1,z2,z6,z2,z1,z2,ze,z4,z1,z4,z6,z4,z1,z4]

theorem cells7_22_ok : scan (2^7) (fun m => test 7 398472 m [] cells7_22[m]!) = true := by decide +kernel

def cells7_23 : Array ℕ := #[zx,159067072,184304577,82295745,125617089,50174913,124240833,338083785,71096257,z4,69720001,z4,37541827,z4,57131972,z4,184107969,144308163,z1,z1,1082914758,557182924,z1,z1,1254810566,z4,z1,z4,2082629580,z4,z1,z4,138031040,z2,111614913,z2,z6,z2,z6,z2,45652929,z4,392568777,z4,z6,z4,z6,z4,147973059,z2,z1,z2,z6,z2,z1,z2,993061836,z4,z1,z4,z6,z4,z1,z4,zx,146487232,za,za,zb,zb,za,za,ze,z4,za,z4,zb,z4,za,z4,184107969,144308163,z1,z1,zb,zb,z1,z1,ze,z4,z1,z4,zb,z4,z1,z4,zx,z2,za,z2,z6,z2,za,z2,ze,z4,za,z4,z6,z4,za,z4,147973059,z2,z1,z2,z6,z2,z1,z2,ze,z4,z1,z4,z6,z4,z1,z4]

theorem cells7_23_ok : scan (2^7) (fun m => test 7 464008 m [] cells7_23[m]!) = true := by decide +kernel

def cells7_24 : Array ℕ := #[zx,45848513,12351425,297635789,71798722,544714700,574075852,297635789,146291649,z4,392643539,z4,657441740,z4,1593978828,z4,112794561,157239251,z1,z1,686802892,1590301644,z1,z1,1199449037,z4,z1,z4,1199449037,z4,z1,z4,37392320,z2,z7,z2,z6,z2,z7,z2,146291649,z4,z7,z4,z6,z4,z7,z4,112794561,z2,z1,z2,z6,z2,z1,z2,1489559498,z4,z1,z4,z6,z4,z1,z4,zx,45848513,12351425,1646510026,zb,zb,zb,zb,ze,z4,ze,z4,zb,z4,zb,z4,zv,zv,z1,z1,zb,zb,z1,z1,ze,z4,z1,z4,zb,z4,z1,z4,zx,z2,z7,z2,z6,z2,z7,z2,ze,z4,z7,z4,z6,z4,z7,z4,zv,z2,z1,z2,z6,z2,z1,z2,ze,z4,z1,z4,z6,z4,z1,z4]

theorem cells7_24_ok : scan (2^7) (fun m => test 7 924808 m [] cells7_24[m]!) = true := by decide +kernel

def cells7_25 : Array ℕ := #[zr,188434369,z1j,226257857,159254465,62754755,29200321,61665220,196619201,z4,71218115,z4,37663681,z4,86959044,z4,205082561,z0,z1,z0,108582851,z0,z1,z0,75028417,z4,z1,z4,124839876,z4,z1,z4,8025025,209351619,z7,z7,z6,z6,z7,z7,146348995,z4,z7,z4,z6,z4,z7,z4,112794561,z0,z1,z0,z6,z0,z1,z0,159509444,z4,z1,z4,z6,z4,z1,z4,zr,45848513,12294083,23325636,zb,zb,zb,zb,ze,z4,ze,z4,zb,z4,zb,z4,184165315,z0,z1,z0,zb,z0,z1,z0,ze,z4,z1,z4,zb,z4,z1,z4,zr,219867076,z7,z7,z6,z6,z7,z7,ze,z4,z7,z4,z6,z4,z7,z4,181527492,z0,z1,z0,z6,z0,z1,z0,ze,z4,z1,z4,z6,z4,z1,z4]

theorem cells7_25_ok : scan (2^7) (fun m => test 7 399560 m [] cells7_25[m]!) = true := by decide +kernel

def cells7_26 : Array ℕ := #[zr,188434369,z1j,226257857,z1j,573502413,z1j,43827145,71160771,z4,87933891,z4,87016388,z4,87016388,z4,171585475,z0,z1,z0,350609356,z0,z1,z0,1758585812,z4,z1,z4,657334217,z4,z1,z4,zr,1544679373,z7,z7,z6,z6,z7,z7,1796882380,z4,z7,z4,z6,z4,z7,z4,181871556,z0,z1,z0,z6,z0,z1,z0,1490100169,z4,z1,z4,z6,z4,z1,z4,zr,45848513,za,za,zb,zb,za,za,ze,z4,za,z4,zb,z4,za,z4,184165315,z0,z1,z0,zb,z0,z1,z0,ze,z4,z1,z4,zb,z4,z1,z4,zr,224616393,z7,z7,z6,z6,z7,z7,ze,z4,z7,z4,z6,z4,z7,z4,181871556,z0,z1,z0,z6,z0,z1,z0,ze,z4,z1,z4,z6,z4,z1,z4]

theorem cells7_26_ok : scan (2^7) (fun m => test 7 465096 m [] cells7_26[m]!) = true := by decide +kernel

def cells7_27 : Array ℕ := #[zr,z0b,z0b,z0b,574527433,75290570,43841481,350731216,968378323,z4,43827148,z4,574527433,z4,82181076,z4,1270368201,z0,z1,z0,1809400780,z0,z1,z0,1270368201,z4,z1,z4,16829260759,z4,z1,z4,zr,z2,z7,z2,z6,z2,z7,z2,1796882380,z4,z7,z4,z6,z4,z7,z4,1796925385,z0,z1,z0,z6,z0,z1,z0,1758585812,z4,z1,z4,z6,z4,z1,z4,zr,188434369,za,za,zb,zb,za,za,ze,z4,za,z4,zb,z4,za,z4,1769605066,z0,z1,z0,zb,z0,z1,z0,ze,z4,z1,z4,zb,z4,z1,z4,zr,z2,z7,z2,z6,z2,z7,z2,ze,z4,z7,z4,z6,z4,z7,z4,1490494416,z0,z1,z0,z6,z0,z1,z0,ze,z4,z1,z4,z6,z4,z1,z4]

theorem cells7_27_ok : scan (2^7) (fun m => test 7 466120 m [] cells7_27[m]!) = true := by decide +kernel

def cells7_28 : Array ℕ := #[zr,1798989765,87991235,352114638,87991236,573961165,87991236,82302932,71218115,z4,71218115,z4,71218116,z4,87991236,z4,1782198213,z0,z1,z0,657843149,z0,z1,z0,880334798,z4,z1,z4,1145558996,z4,z1,z4,zr,195514313,z7,z7,z6,z6,z7,z7,zo,z4,z7,z4,z6,z4,z7,z4,1267156937,z0,z1,z0,z6,z0,z1,z0,zo,z4,z1,z4,z6,z4,z1,z4,zr,224874441,za,za,zb,zb,za,za,ze,z4,za,z4,zb,z4,za,z4,1296517065,z0,z1,z0,zb,z0,z1,z0,ze,z4,z1,z4,zb,z4,z1,z4,zr,224587719,z7,z7,z6,z6,z7,z7,zo,z4,z7,z4,z6,z4,z7,z4,1296230343,z0,z1,z0,z6,z0,z1,z0,zo,z4,z1,z4,z6,z4,z1,z4]

theorem cells7_28_ok : scan (2^7) (fun m => test 7 473288 m [] cells7_28[m]!) = true := by decide +kernel

def cells7_29 : Array ℕ := #[1492788165,587045829,1304571852,352164816,1304514508,587045840,73380807,587045841,1490150347,z4,876524500,z4,842970068,z4,7016985560,z4,301305804,z0,z1,z0,zn,z0,z1,z0,1001932756,z4,z1,z4,zn,z4,z1,z4,301248460,z2,z7,z2,z6,z2,z7,z2,968378324,z4,z7,z4,z6,z4,z7,z4,1797212103,z0,z1,z0,zn,z0,z1,z0,14375052248,z4,z1,z4,zn,z4,z1,z4,1492788165,75215822,za,za,zb,zb,za,za,ze,z4,za,z4,zb,z4,za,z4,1257907152,z0,z1,z0,zn,z0,z1,z0,ze,z4,z1,z4,zn,z4,z1,z4,1492788176,z2,z7,z2,z6,z2,z7,z2,ze,z4,z7,z4,z6,z4,z7,z4,1492788177,z0,z1,z0,zn,z0,z1,z0,ze,z4,z1,z4,zn,z4,z1,z4]

theorem cells7_29_ok : scan (2^7) (fun m => test 7 466376 m [] cells7_29[m]!) = true := by decide +kernel

theorem level8 : Census 8 [] := by
  apply step level7
  apply row_cons cells7_0 cells7_0_ok
  apply row_cons cells7_1 cells7_1_ok
  apply row_cons cells7_2 cells7_2_ok
  apply row_cons cells7_3 cells7_3_ok
  apply row_cons cells7_4 cells7_4_ok
  apply row_cons cells7_5 cells7_5_ok
  apply row_cons cells7_6 cells7_6_ok
  apply row_cons cells7_7 cells7_7_ok
  apply row_cons cells7_8 cells7_8_ok
  apply row_cons cells7_9 cells7_9_ok
  apply row_cons cells7_10 cells7_10_ok
  apply row_cons cells7_11 cells7_11_ok
  apply row_cons cells7_12 cells7_12_ok
  apply row_cons cells7_13 cells7_13_ok
  apply row_cons cells7_14 cells7_14_ok
  apply row_cons cells7_15 cells7_15_ok
  apply row_cons cells7_16 cells7_16_ok
  apply row_cons cells7_17 cells7_17_ok
  apply row_cons cells7_18 cells7_18_ok
  apply row_cons cells7_19 cells7_19_ok
  apply row_cons cells7_20 cells7_20_ok
  apply row_cons cells7_21 cells7_21_ok
  apply row_cons cells7_22 cells7_22_ok
  apply row_cons cells7_23 cells7_23_ok
  apply row_cons cells7_24 cells7_24_ok
  apply row_cons cells7_25 cells7_25_ok
  apply row_cons cells7_26 cells7_26_ok
  apply row_cons cells7_27 cells7_27_ok
  apply row_cons cells7_28 cells7_28_ok
  apply row_cons cells7_29 cells7_29_ok
  exact rows_nil

end EarlyBlockerAtlas

theorem OMA.solution : OMA.R_RamseyNumbers_ramsey_number_four_five_R1_H1_R1_H2_R1.H1 := by
  intro G hg hc
  change EarlyBlockerAtlas.Obstruction G
  by_contra avoid
  obtain ⟨w,hw,_⟩ := EarlyBlockerAtlas.level8 G hg hc avoid
  exact List.not_mem_nil hw
