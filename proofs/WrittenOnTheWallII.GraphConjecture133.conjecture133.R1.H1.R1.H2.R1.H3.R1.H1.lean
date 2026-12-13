import OMAReductions.R_WrittenOnTheWallII_GraphConjecture133_conjecture133_R1_H1_R1_H2_R1_H3_R1
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.NormNum
import Mathlib.Data.Fin.VecNotation
import Mathlib.Data.Fintype.Pi

-- Hoisted literals (identical values, written once)
abbrev z0 : Nat := 690433
abbrev z1 : Nat := 661761
abbrev z2 : Nat := 625153
abbrev z3 : Nat := 596481
abbrev z4 : Nat := 665873
abbrev z5 : Nat := 600593
abbrev z6 : Nat := 669985
abbrev z7 : Nat := 604705
abbrev z8 : Nat := 674097
abbrev z9 : Nat := 608817
abbrev za : Nat := 594433
abbrev zb : Nat := 693249
abbrev zc : Nat := 693505
abbrev zd : Nat := 530689
abbrev ze : Nat := 678209
abbrev zf : Nat := 612929
abbrev zg : Nat := 682321
abbrev zh : Nat := 617041
abbrev zi : Nat := 694065
abbrev zj : Nat := 694049
abbrev zk : Nat := 693793
abbrev zl : Nat := 693777
abbrev zm : Nat := 693521
abbrev zn : Nat := 624385
abbrev zo : Nat := 686433
abbrev zp : Nat := 621153
abbrev zq : Nat := 694321
abbrev zr : Nat := 690545
abbrev zs : Nat := 625265
abbrev zt : Nat := 694337
abbrev zu : Nat := 693025
abbrev zv : Nat := 692993
abbrev zw : Nat := 692753
abbrev zx : Nat := 692481
abbrev zy : Nat := 603169
abbrev zz : Nat := 598801
abbrev z0a : Nat := 694305
abbrev z0b : Nat := 694033
abbrev z0c : Nat := 693761
abbrev z0d : Nat := 607537
abbrev z0e : Nat := 693297
abbrev z0f : Nat := 694081
abbrev z0g : Nat := 693809
abbrev z0h : Nat := 693537
abbrev z0i : Nat := 693265
abbrev z0j : Nat := 611905
abbrev z0k : Nat := 694273
abbrev z0l : Nat := 694353
abbrev z0m : Nat := 723543728962
abbrev z0n : Nat := 723540054578
abbrev z0o : Nat := 719416804130
abbrev z0p : Nat := 718963479090
abbrev z0q : Nat := 718958821666
abbrev z0r : Nat := 714987549202
abbrev z0s : Nat := 714978444066
abbrev z0t : Nat := 714383819042
abbrev z0u : Nat := 714377625618
abbrev z0v : Nat := 710407299330
abbrev z0w : Nat := 710406648338
abbrev z0x : Nat := 709803606034
abbrev z0y : Nat := 709796395010
abbrev z0z : Nat := 705825415426
abbrev z1a : Nat := 705223358466
abbrev z1b : Nat := 691631895634
abbrev z1c : Nat := 689469273170
abbrev z1d : Nat := 689466581826
abbrev z1e : Nat := 654825300802
abbrev z1f : Nat := 654820643378
abbrev z1g : Nat := 650698375970
abbrev z1h : Nat := 650245050930
abbrev z1i : Nat := 650239410466
abbrev z1j : Nat := 646269121042
abbrev z1k : Nat := 646259032866
abbrev z1l : Nat := 645665390882
abbrev z1m : Nat := 645658214418
abbrev z1n : Nat := 641688871170
abbrev z1o : Nat := 641687237138
abbrev z1p : Nat := 641085177874
abbrev z1q : Nat := 641076983810
abbrev z1r : Nat := 637106004226
abbrev z1s : Nat := 636504930306
abbrev z1t : Nat := 622912484434
abbrev z1u : Nat := 620750845010
abbrev z1v : Nat := 620747170626
abbrev z1w : Nat := 616273
abbrev z1x : Nat := 693569
abbrev z1y : Nat := 620641
abbrev z1z : Nat := 694385
abbrev z2a : Nat := 694113
abbrev z2b : Nat := 693841
abbrev z2c : Nat := 723539759394
abbrev z2d : Nat := 718958465042
abbrev z2e : Nat := 714377172994
abbrev z2f : Nat := 710406083362
abbrev z2g : Nat := 705825378834
abbrev z2h : Nat := 701244084482
abbrev z2i : Nat := 696062022738
abbrev z2j : Nat := 691631723330
abbrev z2k : Nat := 689466348082
abbrev z2l : Nat := 654820286754
abbrev z2m : Nat := 650238992402
abbrev z2n : Nat := 645657700354
abbrev z2o : Nat := 641686610722
abbrev z2p : Nat := 637105906194
abbrev z2q : Nat := 632524611842
abbrev z2r : Nat := 627342550098
abbrev z2s : Nat := 622912250690
abbrev z2t : Nat := 620746875442
abbrev z2u : Nat := 721581134898
abbrev z2v : Nat := 721573995842
abbrev z2w : Nat := 719408682034
abbrev z2x : Nat := 705827049602
abbrev z2y : Nat := 705215162242
abbrev z2z : Nat := 701246802034
abbrev z3a : Nat := 701244182658
abbrev z3b : Nat := 700643108738
abbrev z3c : Nat := 700633929330
abbrev z3d : Nat := 696666589026
abbrev z3e : Nat := 696662952050
abbrev z3f : Nat := 696062858866
abbrev z3g : Nat := 696062133602
abbrev z3h : Nat := 692086928978
abbrev z3i : Nat := 692081756002
abbrev z3j : Nat := 691633603938
abbrev z3k : Nat := 687506679106
abbrev z3l : Nat := 687500523090
abbrev z3m : Nat := 652862706738
abbrev z3n : Nat := 652854584642
abbrev z3o : Nat := 650689270834
abbrev z3p : Nat := 637108621442
abbrev z3q : Nat := 636495751042
abbrev z3r : Nat := 632528373874
abbrev z3s : Nat := 632524771458
abbrev z3t : Nat := 631924680578
abbrev z3u : Nat := 631914518130
abbrev z3v : Nat := 627948160866
abbrev z3w : Nat := 627943540850
abbrev z3x : Nat := 627344430706
abbrev z3y : Nat := 627342722402
abbrev z3z : Nat := 623368500818
abbrev z4a : Nat := 623362344802
abbrev z4b : Nat := 622915175778
abbrev z4c : Nat := 618788250946
abbrev z4d : Nat := 618781111890


set_option maxHeartbeats 0 in
section
set_option maxRecDepth 150000 in
section

namespace Graffiti133
variable {V : Type*}
def FourCycleFree (G : SimpleGraph V) : Prop :=
  ∀ a b x y, a ≠ b → G.Adj a x → G.Adj b x → G.Adj a y → G.Adj b y → x = y

theorem fourCycleFree_iff (G : SimpleGraph V) :
    FourCycleFree G ↔ ¬ ∃ a b c d : V, a ≠ b ∧ a ≠ c ∧ a ≠ d ∧
      b ≠ c ∧ b ≠ d ∧ c ≠ d ∧ G.Adj a b ∧ G.Adj b c ∧ G.Adj c d ∧ G.Adj d a := by
  constructor
  · rintro h ⟨a,b,c,d,_,hac,_,_,hbd,_,hab,hbc,hcd,hda⟩
    exact hbd (h a c b d hac hab hbc.symm hda.symm hcd)
  · intro h a c b d hac hab hcb had hcd
    by_contra hbd
    exact h ⟨a,b,c,d,hab.ne,hac,had.ne,hcb.ne.symm,hbd,hcd.ne,hab,hcb.symm,hcd,had.symm⟩

def InducedPath {W : Type*} (H : SimpleGraph W) {k : ℕ} (f : Fin k → W) : Prop :=
  Function.Injective f ∧
    ∀ i j : Fin k, i < j → (H.Adj (f i) (f j) ↔ (i : ℕ) + 1 = j)


theorem inducedList_ofFn (G : SimpleGraph V) {n : ℕ} (f : Fin n→V)
    (hf : Graffiti133.InducedPath G f) : G.isInducedPath (List.ofFn f) := by
  refine ⟨List.nodup_ofFn.mpr hf.1,?_⟩
  intro i j
  have hi : i.val<n := by simpa using i.isLt
  have hj : j.val<n := by simpa using j.isLt
  let a : Fin n := ⟨i.val,hi⟩
  let b : Fin n := ⟨j.val,hj⟩
  have ha : (List.ofFn f).get i=f a := by simp [a,List.get_eq_getElem]
  have hb : (List.ofFn f).get j=f b := by simp [b,List.get_eq_getElem]
  rw [ha,hb]
  rcases lt_trichotomy a b with ab|same|ba
  · rw [hf.2 _ _ ab]
    have ab' : i.val < j.val := ab
    change i.val+1=j.val ↔ _
    omega
  · have eq : i.val=j.val := congrArg (fun t : Fin n => t.val) same
    rw [same]
    simp [show i.val+1≠j.val by omega,show j.val+1≠i.val by omega]
  · rw [SimpleGraph.adj_comm,hf.2 _ _ ba]
    have ba' : j.val < i.val := ba
    change j.val+1=i.val ↔ _
    omega

end Graffiti133

namespace Graffiti133NoFive
open Graffiti133
def Cyclic {n : ℕ} (i j : Fin n) : Prop :=
  i.val+1=j.val ∨ j.val+1=i.val ∨
    (i.val=0 ∧ j.val+1=n) ∨ (j.val=0 ∧ i.val+1=n)

instance {n : ℕ} : DecidableRel (@Cyclic n) := by
  intro i j
  unfold Cyclic
  infer_instance

theorem cyclic_symm {n : ℕ} (i j : Fin n) : Cyclic i j ↔ Cyclic j i := by
  unfold Cyclic
  tauto

variable {V : Type*} [Fintype V] {G : SimpleGraph V}

def Outside {n : ℕ} (c : Fin n → V) (x : V) : Prop := ∀ i, x ≠ c i

structure Hole (G : SimpleGraph V) (n : ℕ) where
  c : Fin n → V
  inj : Function.Injective c
  adj : ∀ i j, G.Adj (c i) (c j) ↔ Cyclic i j


end Graffiti133NoFive

namespace Graffiti133P8Heawood
def ext {n : ℕ} (R : Fin n → Fin n → Prop) (b : Fin n → Bool)
    (i j : Fin (n+1)) : Prop :=
  if hi : i.val < n then
    if hj : j.val < n then R ⟨i.val,hi⟩ ⟨j.val,hj⟩ else b ⟨i.val,hi⟩=true
  else if hj : j.val < n then b ⟨j.val,hj⟩=true else False

instance {n : ℕ} (R : Fin n → Fin n → Prop) [DecidableRel R] (b : Fin n → Bool) :
    DecidableRel (ext R b) := by
  intro i j
  unfold ext
  split <;> split <;> infer_instance

@[simp] theorem ext_old {n : ℕ} (R : Fin n → Fin n → Prop) (b : Fin n → Bool)
    (i j : Fin n) : ext R b i.castSucc j.castSucc ↔ R i j := by
  simp [ext,i.isLt,j.isLt]

@[simp] theorem ext_from_old {n : ℕ} (R : Fin n → Fin n → Prop) (b : Fin n → Bool)
    (i : Fin n) : ext R b i.castSucc (Fin.last n) ↔ b i=true := by
  simp [ext,i.isLt]

@[simp] theorem ext_to_old {n : ℕ} (R : Fin n → Fin n → Prop) (b : Fin n → Bool)
    (i : Fin n) : ext R b (Fin.last n) i.castSucc ↔ b i=true := by
  simp [ext,i.isLt]

@[simp] theorem ext_last {n : ℕ} (R : Fin n → Fin n → Prop) (b : Fin n → Bool) :
    ¬ext R b (Fin.last n) (Fin.last n) := by simp [ext]


def InjectiveFin {n m : ℕ} (p : Fin n → Fin m) : Prop :=
  ∀ i j, p i = p j → i=j
instance {n m : ℕ} (p : Fin n → Fin m) : Decidable (InjectiveFin p) :=
  inferInstanceAs (Decidable (∀ i j, p i=p j → i=j))


end Graffiti133P8Heawood

namespace Graffiti133Eighth
open SimpleGraph Graffiti133 Graffiti133P8Heawood Finset
variable {V : Type*} [Fintype V] {G : SimpleGraph V} {n : ℕ}
structure Model (G : SimpleGraph V) (R : Fin n → Fin n → Prop) where
  f : Fin n → V
  inj : Function.Injective f
  adj (i j) : R i j ↔ G.Adj (f i) (f j)

namespace Model
variable {R : Fin n → Fin n → Prop} (M : Model G R)

def Fresh (v : V) := ∀ i, v ≠ M.f i

noncomputable def contacts (v : V) (i : Fin n) : Bool :=
  @decide (G.Adj v (M.f i)) (Classical.propDecidable _)

@[simp] theorem contacts_true (v : V) (i : Fin n) :
    M.contacts v i = true ↔ G.Adj v (M.f i) := by simp [contacts]

theorem contacts_false (v : V) (i : Fin n) :
    M.contacts v i = false ↔ ¬ G.Adj v (M.f i) := by
  exact Bool.eq_false_iff.trans (not_congr (M.contacts_true v i))

def extend (v : V) (hn : M.Fresh v) {B : Fin n → Bool}
    (hB : ∀ i, B i = true ↔ G.Adj v (M.f i)) : Model G (ext R B) where
  f := Fin.lastCases v M.f
  inj := by
    intro i j
    refine Fin.lastCases ?_ (fun i => ?_) i <;> refine Fin.lastCases ?_ (fun j => ?_) j
    · intro _; rfl
    · intro h
      exact (hn _ (by simpa using h)).elim
    · intro h
      exact (hn _ (by simpa using h.symm)).elim
    · intro h
      exact congrArg Fin.castSucc (M.inj (by simpa using h))
  adj := by
    intro i j
    refine Fin.lastCases ?_ (fun i => ?_) i <;> refine Fin.lastCases ?_ (fun j => ?_) j
    · simp [G.loopless]
    · simpa using hB j
    · simpa only [ext_from_old,Fin.lastCases_castSucc,Fin.lastCases_last,G.adj_comm] using hB i
    · simpa using M.adj i j

@[simp] theorem extend_f_old (v : V) (hn : M.Fresh v) {B : Fin n → Bool}
    (hB : ∀ i, B i = true ↔ G.Adj v (M.f i)) (i : Fin n) :
    (M.extend v hn hB).f i.castSucc = M.f i := by simp [extend]

@[simp] theorem extend_f_new (v : V) (hn : M.Fresh v) {B : Fin n → Bool}
    (hB : ∀ i, B i = true ↔ G.Adj v (M.f i)) :
    (M.extend v hn hB).f (Fin.last n) = v := by simp [extend]

def changeRel {S : Fin n → Fin n → Prop} (h : ∀ i j, S i j ↔ R i j) : Model G S :=
  ⟨M.f,M.inj,fun i j => (h i j).trans (M.adj i j)⟩


end Model
end Graffiti133Eighth


namespace Graffiti133C9
open Finset

inductive CliqueCert where
  | color (colors : List Nat)
  | split (pivot : Nat) (without withPivot : CliqueCert)

def certOK (A : Nat → Nat → Bool) (L : List Nat) (k : Nat) : CliqueCert → Bool
  | .color c =>
    let col := fun i => c.getD i k
    L.all (fun i => decide (col i < k) &&
      L.all (fun j => (i == j) || !(A i j) || (col i != col j)))
  | .split v l r =>
    decide (0 < k) &&
      certOK A (L.filter (fun i => i != v)) k l &&
      certOK A (L.filter (fun i => (i != v) && A i v)) (k-1) r

theorem card_of_cliqueCert (A : Nat → Nat → Bool) (C : CliqueCert) (L : List Nat) (k : Nat)
    (ok : certOK A L k C = true) (S : Finset Nat)
    (mem : ∀ i∈S, i∈L) (clique : ∀ i∈S, ∀ j∈S, i≠j → A i j=true) : S.card ≤ k := by
  induction C generalizing L k S with
  | color c =>
    let col := fun i => c.getD i k
    apply (Finset.card_le_card_of_injOn (t := Finset.range k) col ?_ ?_).trans
    · simp
    · intro i hi
      have row := List.all_eq_true.mp ok i (mem i hi)
      exact Finset.mem_range.mpr (of_decide_eq_true ((Iff.of_eq (Bool.and_eq_true _ _)).mp row).1)
    · intro i hi j hj eq
      by_contra ne
      have row := List.all_eq_true.mp ok i (mem i hi)
      have colcert := List.all_eq_true.mp ((Iff.of_eq (Bool.and_eq_true _ _)).mp row).2 j (mem j hj)
      simp [ne,clique i hi j hj ne] at colcert
      exact colcert eq
  | split v left right ihl ihr =>
    have h := (Iff.of_eq (Bool.and_eq_true _ _)).mp ok
    have q := (Iff.of_eq (Bool.and_eq_true _ _)).mp h.1
    have pos : 0<k := of_decide_eq_true q.1
    by_cases hv : v∈S
    · have hr := ihr (L.filter (fun i => (i != v) && A i v)) (k-1) h.2 (S.erase v)
        (fun i hi => by
          obtain ⟨ne,hi⟩ := Finset.mem_erase.mp hi
          exact List.mem_filter.mpr ⟨mem i hi,by simp [ne,clique i hi v hv ne]⟩)
        (fun i hi j hj ne => clique i (Finset.mem_of_mem_erase hi) j (Finset.mem_of_mem_erase hj) ne)
      have hs := Finset.card_erase_add_one hv
      omega
    · exact ihl (L.filter (fun i => i != v)) k q.2 S
        (fun i hi => List.mem_filter.mpr ⟨mem i hi,by
          have ne : i≠v := fun e => hv (e ▸ hi)
          simp [ne]⟩) clique

end Graffiti133C9
namespace Graffiti133C9
def masks : List Nat := [9, 17, 33, 65, 18, 34, 66, 130, 36, 68, 132, 260, 72, 136, 264, 144, 272, 288, 19, 35, 67, 25, 73, 265, 49, 273, 97, 289, 38, 70, 134, 50, 146, 98, 194, 76, 140, 268, 100, 292, 196, 388, 152, 280, 200, 392, 304, 400, 51, 99, 281, 305, 102, 198, 204, 396, 408]
def Jrows : List Nat := [106676746267917278, 67795740617594557, 135239637394734459, 132221769618488311, 138195135606013423, 127436649718541278, 111725679366231997, 98480897421459323, 121297229137567485, 75957112353013227, 4350688850017238, 97950387924891581, 49372426911281119, 7753394649161405, 14591445780118891, 51645121862532603, 32129857818651607, 69132334626889663, 139884251968683693, 136444691104333146, 129758837147302837, 68349901176821724, 124394313077485558, 32604711452130282, 139673149829758649, 68138794747090901, 136444693518417267, 139672602492092347, 129757993124489949, 112005742187763115, 76522472655010647, 136444704191610318, 62623759575252847, 129758525497928605, 112006049546360635, 76502394753461727, 8796658338814654, 16840428210861437, 112007409709866219, 101257461372942079, 76500177479743959, 8818408053207998, 16610214750805501, 32371614991166443, 8798995878956735, 16607881501449597, 68138382440849367, 32371748145884155, 135319079497170568, 127507860625161489, 32109999939033064, 67615014895239121, 111743577384020107, 75976943088947479, 4442592297027775, 7670501270786430, 14357212337802237]
def Erows : List Nat := [17592253157384, 1099511629312, 68719485952, 34361839617, 140754668257408, 35184372113408, 8796093104128, 4400194027536, 2199157606400, 33619970, 16777222, 70643622215936, 9437193, 524324, 8589934688, 1074004112, 536871488, 137707391232, 32768, 8192, 4096, 8, 0, 4096, 1024, 512, 1, 256, 131072, 65536, 32768, 128, 0, 16384, 16, 8, 4, 131072, 2048, 0, 2, 256, 128, 64, 1, 32, 2048, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def TkRows : List Nat := [9352478838694450801441446672, 5535701065104425911032107056, 4594517880543670837582914728, 1652034888414048436826398468, 9903520092779110767878078147, 9782743357019542635628723462, 6857261818836545871923861520, 409239410130886585161866260, 5536230043966475528735454249, 2098967608550630153802185753, 8741778339955259296006882236, 377638979516895950778417913, 9754852011153537961913623547, 5564724798683995976879772468, 9874431717339690018568835070, 3975585639791185360740696248, 1586595275602693090954585849, 7975347524068748742778516463, 7447942139043077509525596127, 353113691343281844722462551, 8123227259191273184320639741, 1276625333471601274087012863, 7897973826019203224961049595, 416905254544205591333758943, 868961080558097056298286967, 6055624317211449846234610966, 7486628804653125944241354735, 778711934632199147549224791, 3349346707061061935024823357, 6077107542969673376742489407, 5638431424707518045211269168, 5638431424707518044137527344, 2708023350826643616558895272, 2708023350826643612263927976, 406238551423976405684714758, 406238551423976388504845574, 860762267143558006067682324, 860762267143557937348205588, 7495340081669793844621492985, 7495340081669793569743586041, 348199007225210202856367099, 348199007225209103344739323, 7427701921667257401333573615, 7427701921667253003287062511, 309497295390370562728652767, 309497295390352970542608351, 773757497722314651910520663, 773757497722244283166342999, 8104867286782869293408000273, 29736223504414420914226, 3356030046726913084412944556, 5458329885814234887028888833, 6106924767552630469978476097, 8580973382159488319810526149, 7486288783259561785790355397, 409257365702248523638492680, 8539891097289214483395344678, 1237940187539376409225286192, 61390847593899339309874, 19397129695874292984802066, 5619094293118520708724115536, 386856557452734013007844500, 7427640678471294115620643997, 7930553395695172212574806169, 75788462663534497166357, 1479921993123891220727953944, 5494631657477547068552864363, 6182501008942294474350750315, 6247764060495418742715270584, 377184892613533925057776249, 8516891844020203759659397563, 348350641156870402839611096, 8003193373400307514850313948, 8032338526621988255473440158, 5454756308781132557924930846, 5523582329011756706147213876, 19678119581143360873186165, 773724367363339468458249045, 6114822353474520280619895060, 2707993835995316147397640344, 19381846431049435688629522, 5138082359106160208930202, 1269387458286429959947441208, 855962757588371209775525493, 8594382189270585006552820925, 309516748631507989792648531, 339458130485533715846063006, 9005209598237731143528149814, 6480219825171280636888709562, 7457109131971070131629478517, 5420823707337505734232495741, 793675162203632033508807733, 2340855165920633214228395379]
def TkEnds : List (List Nat) := [[18],[19],[20],[21],[22],[23],[24],[25],[26],[27],[28],[29],[30],[31],[32],[33],[34],[35],[36],[37],[38],[39],[40],[41],[42],[43],[44],[45],[46],[47],[48],[48],[49],[49],[50],[50],[51],[51],[52],[52],[53],[53],[54],[54],[55],[55],[56],[56],[15,18],[13,19],[12,20],[0,26],[0,3],[0,12],[0,44],[3,21],[12,23],[1,9],[1,40],[1,10],[10,24],[9,25],[2,36],[2,10],[2,13],[8,27],[3,35],[3,12],[17,28],[16,29],[15,30],[4,34],[4,7],[4,15],[4,47],[7,31],[5,13],[5,45],[5,14],[14,33],[6,43],[6,14],[6,16],[7,42],[7,15],[17,37],[8,41],[8,11],[8,17],[11,38],[9,16],[11,46],[11,17]]
def tokenCert : CliqueCert := .split 43 (.split 22 (.split 39 (.split 53 (.split 18 (.split 5 (.split 45 (.split 86 (.split 47 (.split 54 (.split 74 (.color [5, 4, 8, 3, 0, 9, 5, 3, 4, 7, 5, 4, 2, 6, 2, 5, 2, 0, 9, 1, 4, 1, 9, 1, 3, 7, 0, 3, 6, 7, 5, 6, 4, 5, 3, 7, 6, 7, 4, 9, 2, 8, 0, 9, 1, 9, 3, 9, 7, 3, 0, 6, 6, 9, 9, 6, 7, 5, 3, 3, 6, 4, 4, 7, 4, 5, 8, 0, 8, 6, 8, 4, 4, 7, 9, 4, 3, 6, 6, 4, 3, 8, 6, 2, 2, 3, 9, 1, 5, 1, 4, 3, 3]) (.color [8, 4, 5, 2, 2, 8, 8, 8, 4, 8, 1, 8, 5, 8, 8, 5, 4, 3, 8, 3, 8, 1, 8, 8, 8, 8, 8, 8, 8, 0, 8, 8, 4, 7, 8, 8, 8, 8, 8, 8, 5, 7, 3, 8, 8, 8, 8, 8, 8, 6, 8, 2, 2, 8, 8, 6, 8, 8, 3, 8, 8, 8, 8, 8, 8, 8, 5, 8, 5, 8, 8, 7, 4, 8, 8, 8, 6, 8, 8, 8, 8, 8, 8, 8, 8, 6, 8, 6, 1, 8, 8, 8, 7])) (.split 51 (.split 33 (.color [1, 8, 5, 8, 8, 8, 5, 4, 4, 5, 2, 8, 3, 8, 1, 5, 8, 8, 8, 3, 8, 2, 8, 8, 8, 8, 0, 8, 4, 8, 8, 8, 5, 8, 8, 8, 4, 6, 2, 8, 8, 8, 8, 8, 8, 8, 8, 8, 5, 8, 8, 8, 4, 8, 8, 8, 8, 6, 8, 8, 8, 6, 8, 8, 8, 8, 8, 8, 5, 8, 6, 8, 3, 1, 8, 8, 8, 8, 8, 3, 8, 8, 8, 8, 6, 6, 8, 8, 8, 8, 8, 7, 7]) (.color [7, 7, 7, 7, 7, 7, 7, 4, 7, 7, 7, 7, 3, 7, 2, 7, 7, 7, 7, 3, 7, 6, 7, 7, 7, 7, 0, 7, 4, 7, 7, 7, 1, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 5, 7, 7, 2, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 6, 7])) (.color [2, 7, 7, 7, 7, 7, 7, 7, 0, 7, 4, 7, 5, 7, 2, 7, 7, 7, 7, 3, 7, 3, 7, 7, 7, 7, 1, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 4, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 5, 7, 6, 7, 7, 2, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 6, 7, 7, 7, 7, 7, 7, 3]))) (.split 16 (.color [4, 4, 5, 8, 2, 8, 5, 8, 5, 5, 1, 7, 3, 4, 8, 5, 8, 2, 8, 8, 1, 1, 8, 8, 8, 8, 8, 8, 8, 8, 4, 5, 4, 5, 8, 8, 8, 8, 1, 8, 3, 7, 8, 8, 8, 8, 0, 8, 8, 8, 8, 6, 3, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 6, 7, 8, 8, 8, 8, 4, 4, 8, 8, 3, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 1, 8, 6, 8, 8, 8]) (.color [3, 7, 7, 7, 1, 7, 4, 7, 7, 2, 4, 7, 7, 3, 7, 7, 7, 1, 7, 7, 5, 2, 7, 7, 7, 7, 7, 7, 7, 7, 3, 4, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 0, 7, 7, 7, 7, 7, 6, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 4, 5, 7, 7, 7, 7, 3, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7]))) (.split 75 (.color [8, 7, 4, 3, 2, 8, 8, 3, 7, 4, 8, 8, 8, 1, 1, 4, 8, 2, 8, 8, 8, 8, 8, 0, 3, 8, 8, 8, 5, 8, 8, 8, 4, 7, 3, 5, 6, 7, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 2, 8, 8, 8, 8, 5, 8, 8, 8, 8, 8, 5, 8, 8, 8, 7, 6, 2, 8, 8, 8, 8, 1, 6, 8, 8, 8, 8, 5, 6, 8, 8, 8, 5, 7, 8, 8, 8, 4, 8, 8, 8, 8]) (.color [7, 7, 4, 7, 4, 7, 7, 7, 7, 2, 7, 7, 7, 0, 7, 7, 7, 5, 7, 7, 7, 7, 7, 1, 3, 7, 7, 7, 7, 7, 7, 7, 7, 7, 2, 3, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 6, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 6, 4, 4, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 5, 5, 7, 7, 7, 6, 7, 7, 7, 7]))) (.split 9 (.split 68 (.color [5, 4, 1, 5, 1, 8, 4, 4, 1, 8, 7, 3, 8, 3, 2, 6, 2, 8, 8, 8, 3, 8, 8, 8, 8, 8, 8, 8, 4, 8, 4, 5, 1, 6, 8, 8, 4, 5, 3, 8, 8, 8, 8, 8, 0, 8, 8, 8, 6, 8, 6, 8, 8, 8, 8, 4, 8, 8, 8, 8, 8, 8, 8, 8, 8, 7, 8, 1, 8, 8, 8, 6, 8, 3, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 7, 8, 8, 8, 8]) (.color [7, 7, 7, 3, 3, 7, 7, 6, 4, 7, 0, 7, 7, 7, 2, 7, 4, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 1, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 6, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 5, 7, 2, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7])) (.color [1, 7, 7, 1, 3, 7, 7, 7, 7, 7, 4, 6, 7, 1, 2, 7, 2, 7, 7, 7, 5, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 4, 7, 7, 7, 7, 7, 0, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 3, 7, 7, 7, 7, 7, 7, 7, 7, 7, 5, 7, 4, 7, 7, 7, 6, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7]))) (.split 89 (.color [8, 5, 3, 8, 8, 8, 8, 8, 6, 8, 0, 4, 3, 5, 1, 3, 4, 2, 8, 8, 0, 0, 8, 8, 1, 8, 2, 8, 5, 1, 5, 6, 4, 7, 8, 8, 8, 8, 0, 8, 3, 4, 2, 8, 8, 8, 8, 8, 8, 4, 4, 8, 8, 8, 8, 8, 2, 6, 3, 8, 8, 8, 8, 8, 8, 8, 3, 3, 3, 2, 1, 8, 8, 8, 8, 6, 2, 8, 8, 8, 8, 8, 4, 7, 1, 8, 8, 0, 7, 8, 2, 6, 4]) (.color [7, 7, 2, 7, 7, 7, 7, 7, 7, 7, 7, 7, 4, 7, 4, 7, 7, 7, 7, 7, 0, 7, 7, 7, 5, 7, 7, 7, 3, 1, 2, 3, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 6, 7, 7, 7, 7, 7, 1, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 6, 7, 7, 6, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 4, 4, 7, 7, 7, 7, 7, 7, 5, 5]))) (.color [6, 3, 2, 7, 2, 8, 3, 4, 2, 3, 1, 8, 8, 6, 0, 3, 8, 8, 8, 8, 8, 1, 8, 8, 8, 8, 8, 8, 4, 8, 3, 5, 2, 3, 4, 7, 4, 6, 1, 8, 8, 8, 8, 8, 8, 8, 8, 8, 3, 8, 3, 8, 8, 8, 8, 4, 8, 5, 8, 8, 8, 5, 5, 8, 8, 8, 8, 2, 3, 8, 8, 8, 5, 6, 8, 5, 8, 8, 3, 5, 8, 8, 8, 8, 0, 8, 8, 8, 8, 8, 8, 7, 4])) (.color [6, 8, 2, 8, 8, 8, 6, 3, 3, 7, 8, 5, 0, 8, 0, 8, 0, 8, 8, 1, 5, 1, 8, 8, 4, 8, 8, 4, 3, 8, 8, 8, 5, 7, 8, 8, 3, 6, 8, 8, 0, 2, 8, 8, 8, 8, 8, 8, 7, 8, 7, 5, 2, 8, 8, 8, 8, 4, 2, 8, 8, 4, 8, 8, 4, 6, 8, 3, 8, 8, 2, 5, 5, 6, 8, 8, 8, 8, 8, 8, 8, 6, 8, 0, 0, 4, 8, 1, 7, 1, 8, 4, 4])) (.split 28 (.color [2, 8, 8, 1, 1, 1, 3, 3, 8, 3, 8, 8, 8, 8, 2, 8, 8, 8, 5, 4, 8, 8, 8, 4, 5, 3, 5, 4, 8, 3, 8, 8, 8, 8, 1, 3, 3, 7, 0, 8, 8, 8, 8, 8, 4, 5, 4, 5, 3, 8, 8, 8, 1, 8, 6, 6, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 6, 7, 7, 8, 8, 8, 8, 8, 4, 4]) (.color [1, 7, 7, 1, 3, 1, 7, 7, 7, 7, 7, 7, 7, 7, 2, 7, 7, 7, 6, 4, 7, 7, 7, 5, 7, 7, 3, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 0, 7, 7, 7, 7, 7, 4, 5, 7, 7, 2, 7, 7, 7, 7, 7, 6, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 4, 7, 7, 7, 7, 7, 7, 5, 7]))) (.split 75 (.color [7, 3, 8, 7, 2, 4, 5, 6, 2, 6, 8, 8, 8, 3, 0, 8, 8, 8, 8, 8, 8, 1, 8, 8, 8, 4, 8, 8, 6, 0, 3, 5, 2, 3, 4, 6, 5, 6, 8, 8, 8, 8, 8, 8, 8, 8, 0, 4, 8, 5, 8, 3, 8, 4, 8, 8, 7, 8, 5, 8, 8, 8, 8, 8, 5, 5, 8, 8, 8, 8, 8, 8, 3, 8, 4, 8, 8, 8, 8, 8, 5, 8, 5, 8, 8, 8, 8, 1, 5, 8, 8, 5, 6]) (.color [7, 7, 7, 7, 1, 1, 7, 7, 7, 3, 7, 7, 7, 0, 7, 7, 7, 7, 7, 7, 7, 2, 7, 7, 7, 3, 7, 7, 7, 3, 7, 7, 7, 7, 1, 3, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 4, 5, 7, 7, 7, 7, 7, 7, 7, 7, 3, 7, 4, 7, 7, 7, 7, 7, 7, 6, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 4, 7, 7, 7, 7, 7, 7, 2, 4, 7, 7, 7, 5]))) (.split 8 (.color [1, 3, 3, 4, 8, 4, 3, 4, 8, 3, 2, 8, 8, 1, 1, 3, 8, 8, 8, 8, 8, 2, 8, 8, 8, 5, 8, 8, 5, 5, 1, 3, 3, 7, 4, 5, 4, 5, 8, 8, 8, 8, 0, 8, 8, 8, 8, 8, 8, 8, 8, 4, 4, 8, 8, 7, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 3, 8, 8, 8, 1, 8, 6, 6, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 6, 7]) (.color [1, 7, 7, 4, 7, 5, 7, 7, 7, 7, 1, 7, 7, 1, 3, 7, 7, 7, 7, 7, 7, 2, 7, 7, 7, 6, 7, 7, 7, 3, 7, 7, 7, 7, 4, 5, 7, 7, 7, 7, 7, 7, 0, 7, 7, 7, 7, 7, 7, 7, 7, 5, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 2, 7, 7, 7, 7, 7, 6, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 4]))

def okPair (i j : Nat) : Bool := (Jrows.getD i 0).testBit j
def mayEdge (i j : Nat) : Bool := (Erows.getD i 0).testBit j
def tokenEdge (i j : Nat) : Bool := (TkRows.getD i 0).testBit j

theorem tokenCert_checked : certOK tokenEdge (List.range 93) 9 tokenCert = true := by decide

theorem tokenClique_bound (T : Finset Nat) (ht : ∀ i∈T,i<93)
    (hedge : ∀ i∈T, ∀ j∈T, i≠j → tokenEdge i j=true) : T.card ≤ 9 :=
  card_of_cliqueCert tokenEdge tokenCert (List.range 93) 9 tokenCert_checked T
    (fun i hi => List.mem_range.mpr (ht i hi)) hedge

end Graffiti133C9


namespace Graffiti133C9
open SimpleGraph Graffiti133 Graffiti133NoFive Graffiti133P8Heawood Graffiti133Eighth

def maskBit (m : Nat) (i : Fin 9) : Bool := m.testBit i.val
def encode : (n : Nat) → (Fin n → Bool) → Nat
  | 0, _ => 0
  | n+1, b => 2 * encode n (fun j => b j.succ) + (b 0).toNat

theorem encode_bound (n : Nat) (b : Fin n → Bool) : encode n b < 2^n := by
  induction n with
  | zero => simp [encode]
  | succ n ih =>
    simp only [encode,Nat.pow_succ]
    have hh := ih (fun j => b j.succ)
    cases e : b 0 <;> simp [e] <;> omega

theorem encode_correct (n : Nat) (b : Fin n → Bool) (i : Fin n) :
    (encode n b).testBit i.val = b i := by
  induction n with
  | zero => exact Fin.elim0 i
  | succ n ih =>
    have h0 : (b 0).toNat < 2^1 := by cases e : b 0 <;> simp [e]
    have bitStep := Nat.testBit_two_pow_mul_add (encode n (fun j => b j.succ)) h0
    refine Fin.cases ?_ (fun j => ?_) i
    · change (2 * encode n (fun j => b j.succ) + (b 0).toNat).testBit 0 = b 0
      rw [bitStep]
      cases e : b 0 <;> simp [e]
    · change (2 * encode n (fun j => b j.succ) + (b 0).toNat).testBit (j.val+1) = b j.succ
      rw [bitStep]
      simpa using ih (fun j => b j.succ) j

def Single (m : Nat) : Fin 10 → Fin 10 → Prop := ext (@Cyclic 9) (maskBit m)
instance (m : Nat) : DecidableRel (Single m) := inferInstanceAs (DecidableRel (ext (@Cyclic 9) (maskBit m)))

def msecond (m : Nat) (e : Bool) (i : Fin 10) : Bool := if h : i.val<9 then maskBit m ⟨i.val,h⟩ else e

def Double (a b : Nat) (e : Bool) : Fin 11 → Fin 11 → Prop := ext (Single a) (msecond b e)
instance (a b : Nat) (e : Bool) : DecidableRel (Double a b e) :=
  inferInstanceAs (DecidableRel (ext (Single a) (msecond b e)))

structure Good9 {n : Nat} (R : Fin n → Fin n → Prop) : Prop where
  h4 : ∀ i j a b, i≠j → a≠b → R i a → R j a → R i b → R j b → False
  h9 : ∀ p : Fin 9 → Fin n, InjectiveFin p →
      (∀ i j, i<j → (R (p i) (p j) ↔ i.val+1=j.val)) → False

theorem modelGood9 {V : Type*} [Fintype V] {G : SimpleGraph V} {n : Nat}
    {R : Fin n → Fin n → Prop} (M : Model G R) (h4 : FourCycleFree G)
    (h9 : ¬∃ f : Fin 9 → V, InducedPath G f) : Good9 R where
  h4 := fun i j a b hij hab ha ha' hb hb' => hab (M.inj
    (h4 _ _ _ _ (M.inj.ne hij) ((M.adj _ _).mp ha) ((M.adj _ _).mp ha')
      ((M.adj _ _).mp hb) ((M.adj _ _).mp hb')))
  h9 := fun p hp edges => h9 ⟨M.f ∘ p, M.inj.comp (fun {_ _} => hp _ _),fun i j h =>
      (M.adj _ _).symm.trans (edges _ _ h)⟩

def digit (w i : Nat) := (w / 16^i) % 16

def decode {n : Nat} (w i : Nat) : Fin (n+1) :=
  ⟨digit w i % (n+1),Nat.mod_lt _ (Nat.succ_pos _)⟩

def witnessOK {n : Nat} (R : Fin (n+1) → Fin (n+1) → Prop) [DecidableRel R]
    (pass : Bool) (w : Nat) : Bool :=
  if digit w 0 = 0 then pass else
  if digit w 0 = 1 then
    let a := decode (n:=n) w 1
    let b := decode (n:=n) w 2
    let c := decode (n:=n) w 3
    let d := decode (n:=n) w 4
    decide (a≠b ∧ c≠d ∧ R a c ∧ R b c ∧ R a d ∧ R b d)
  else
    let p := fun i : Fin 9 => decode (n:=n) w (i.val+1)
    decide (InjectiveFin p ∧ ∀ i j, i < j → (R (p i) (p j) ↔ i.val + 1 = j.val))

theorem witnessOK_sound {n : Nat} (R : Fin (n+1) → Fin (n+1) → Prop) [DecidableRel R]
    (pass : Bool) (w : Nat) (hw : witnessOK R pass w = true) (hg : Good9 R) :
    pass = true := by
  unfold witnessOK at hw
  split at hw
  · exact hw
  · split at hw
    · obtain ⟨h1,h2,h3,h4,h5,h6⟩ := of_decide_eq_true hw
      exact (hg.h4 _ _ _ _ h1 h2 h3 h4 h5 h6).elim
    · have h := of_decide_eq_true hw
      exact (hg.h9 _ h.1 h.2).elim

end Graffiti133C9
namespace Graffiti133C9
open Graffiti133NoFive Graffiti133P8Heawood

def cycRaw (i j : Nat) : Bool :=
  decide (i+1=j ∨ j+1=i ∨ (i=0 ∧ j+1=9) ∨ (j=0 ∧ i+1=9))

def doubleRaw (a b : Nat) (e : Bool) (i j : Nat) : Bool :=
  if i < 9 then
    if j < 9 then cycRaw i j else if j = 9 then a.testBit i else b.testBit i
  else if j < 9 then
    if i = 9 then a.testBit j else b.testBit j
  else
    if i = j then false else e

theorem doubleRaw_correct (a b : Nat) (e : Bool) (i j : Fin 11) :
    doubleRaw a b e i.val j.val = true ↔ Double a b e i j := by
  fin_cases i <;> fin_cases j <;>
    simp [doubleRaw,Double,ext,Single,msecond,maskBit,cycRaw,Cyclic]

def fastDecode (w i : Nat) := digit w i % 11

def fastWitnessOK (A : Nat → Nat → Bool) (pass : Bool) (w : Nat) : Bool :=
  if digit w 0 = 0 then pass else
  if digit w 0 = 1 then
    let i := fastDecode w 1
    let j := fastDecode w 2
    let a := fastDecode w 3
    let b := fastDecode w 4
    (i != j) && (a != b) && A i a && A j a && A i b && A j b
  else
    let p := fun i => fastDecode w (i+1)
    (List.range 9).all fun i =>
      (List.range 9).all fun j =>
        if i<j then (p i != p j) && (A (p i) (p j) == (i+1==j)) else true

theorem fastWitness_sound (a b : Nat) (e pass : Bool) (w : Nat)
    (hw : fastWitnessOK (doubleRaw a b e) pass w = true) (hg : Good9 (Double a b e)) :
    pass = true := by
  unfold fastWitnessOK at hw
  split at hw
  · exact hw
  · split at hw
    · simp only [Bool.and_eq_true, bne_iff_ne] at hw
      obtain ⟨⟨⟨⟨⟨ij,ab⟩,ia⟩,ja⟩,ib⟩,jb⟩ := hw
      exact (hg.h4 (decode (n:=10) w 1) (decode w 2) (decode w 3) (decode w 4)
        (fun x=>ij (congrArg Fin.val x)) (fun x=>ab (congrArg Fin.val x))
        ((doubleRaw_correct ..).mp ia) ((doubleRaw_correct ..).mp ja)
        ((doubleRaw_correct ..).mp ib) ((doubleRaw_correct ..).mp jb)).elim
    · let p : Fin 9 → Fin 11 := fun i => decode w (i.val+1)
      have row (i j : Fin 9) (lt : i<j) :
          p i ≠ p j ∧ (doubleRaw a b e (p i).val (p j).val = true ↔ i.val+1=j.val) := by
        have z := List.all_eq_true.mp
          (List.all_eq_true.mp hw i.val (List.mem_range.mpr i.isLt)) j.val (List.mem_range.mpr j.isLt)
        have klt : i.val < j.val := lt
        rw [if_pos klt] at z
        have zz := (Iff.of_eq (Bool.and_eq_true _ _)).mp z
        refine ⟨fun ne => ?_,?_⟩
        · exact (bne_iff_ne.mp zz.1) (congrArg Fin.val ne)
        · change (doubleRaw a b e (fastDecode w (i.val+1)) (fastDecode w (j.val+1)) = true ↔ i.val+1=j.val)
          have eq := beq_iff_eq.mp zz.2
          rw [eq]
          simp
      apply (hg.h9 p ?_ (fun i j h => (doubleRaw_correct ..).symm.trans (row i j h).2)).elim
      intro i j eq
      rcases lt_trichotomy i j with lt | same | gt
      · exact ((row i j lt).1 eq).elim
      · exact same
      · exact ((row j i gt).1 eq.symm).elim

end Graffiti133C9
namespace Graffiti133C9
def singleW : List Nat := [0, 620746851106, 622912230450, 620746851106, 627943307266, za, 627943307266, za, 632524603410, 0, zz, zz, 632524603410, za, zz, za, 637105864994, 0, 0, 0, zy, za, zy, za, 637105864994, 0, zz, zz, zy, za, zz, za, 641686573618, 0, 0, 0, 0, za, 0, za, z0d, z0d, zz, zz, z0d, za, zz, za, 641686573618, 0, 0, 0, zy, za, zy, za, z0d, z0d, zz, zz, zy, za, zz, za, 646258434882, 0, 0, 0, 0, za, 0, za, 0, 0, zz, zz, 0, za, zz, za, z0j, z0j, z0j, z0j, zy, za, zy, za, z0j, z0j, zz, zz, zy, za, zz, za, 646258434882, 0, 0, 0, 0, za, 0, za, z0d, z0d, zz, zz, z0d, za, zz, za, z0j, z0j, z0j, z0j, zy, za, zy, za, z0d, z0d, zz, zz, zy, za, zz, za, 650238959874, zn, 0, zn, 0, za, 0, za, 0, zn, zz, zn, 0, za, zz, za, 0, zn, 0, zn, zy, za, zy, za, 0, zn, zz, zn, zy, za, zz, za, z1w, zn, z1w, zn, z1w, za, z1w, za, z0d, zn, zz, zn, z0d, za, zz, za, z1w, zn, z1w, zn, zy, za, zy, za, z0d, zn, zz, zn, zy, za, zz, za, 650688738386, zn, 0, zn, 0, za, 0, za, 0, zn, zz, zn, 0, za, zz, za, z0j, zn, z0j, zn, zy, za, zy, za, z0j, zn, zz, zn, zy, za, zz, za, z1w, zn, z1w, zn, z1w, za, z1w, za, z0d, zn, zz, zn, z0d, za, zz, za, z0j, zn, z0j, zn, zy, za, zy, za, z0d, zn, zz, zn, zy, za, zz, za, 654820258322, 654820258322, zd, zd, 0, za, zd, za, 0, 0, zd, zd, 0, za, zd, za, 0, 0, zd, zd, zy, za, zd, za, 0, 0, zd, zd, zy, za, zd, za, 0, 0, zd, zd, 0, za, zd, za, z0d, z0d, zd, zd, z0d, za, zd, za, 0, 0, zd, zd, zy, za, zd, za, z0d, z0d, zd, zd, zy, za, zd, za, z1y, z1y, zd, zd, z1y, za, zd, za, z1y, z1y, zd, zd, z1y, za, zd, za, z0j, z0j, zd, zd, zy, za, zd, za, z0j, z0j, zd, zd, zy, za, zd, za, z1y, z1y, zd, zd, z1y, za, zd, za, z0d, z0d, zd, zd, z0d, za, zd, za, z0j, z0j, zd, zd, zy, za, zd, za, z0d, z0d, zd, zd, zy, za, zd, za, 650238959874, zn, zd, zn, 0, za, zd, za, 0, zn, zd, zn, 0, za, zd, za, 0, zn, zd, zn, zy, za, zd, za, 0, zn, zd, zn, zy, za, zd, za, z1w, zn, zd, zn, z1w, za, zd, za, z0d, zn, zd, zn, z0d, za, zd, za, z1w, zn, zd, zn, zy, za, zd, za, z0d, zn, zd, zn, zy, za, zd, za, z1y, zn, zd, zn, z1y, za, zd, za, z1y, zn, zd, zn, z1y, za, zd, za, z0j, zn, zd, zn, zy, za, zd, za, z0j, zn, zd, zn, zy, za, zd, za, z1w, zn, zd, zn, z1w, za, zd, za, z0d, zn, zd, zn, z0d, za, zd, za, z0j, zn, zd, zn, zy, za, zd, za, z0d, zn, zd, zn, zy, za, zd, za]
def doubleW (e : Bool) : List (List Nat) := if e then
[[0, z9, 581526172178, 0, z3, z3, z3, z3, z6, z6, z6, z2, 0, 298091872546, z2, z9, z2, z2, z3, z3, z3, zv, zv, zv, z9, z2, 0, z2, z3, z3, z3, z3, z3, z3, z3, z6, z6, z2, z6, z2, z6, z2, z9, z2, 0, z2, z2, z2, z3, z3, zv, z2, z3, z3, z6, z2, z2], [z8, 0, zf, 581608682002, z3, z3, z3, z3, zf, 0, 0, z2, z8, z8, z2, 371423449650, z2, z2, zb, z3, z3, zb, z8, z2, zb, zb, zf, z2, z3, z3, z3, z3, z3, z3, z3, z8, z8, z2, zf, z2, 0, z2, z8, z2, z8, z2, z2, z2, zb, z3, zb, zb, z3, z3, z8, z2, z2], [581525189138, ze, 0, zh, z3, z3, z3, z3, 444539216706, zh, 0, z2, zh, 0, z2, ze, z2, z2, z3, zc, z3, ze, zh, z2, zc, z2, zc, zc, z3, z3, z3, z3, z3, z3, z3, zh, 0, z2, zh, z2, zh, z2, ze, z2, zh, z2, z2, z2, zc, zc, z2, zc, z3, z3, zh, z2, z2], [0, 581592953362, zg, 0, z3, z3, z3, z3, zg, 515557700690, zp, z2, 0, zp, z2, zp, z2, z2, z3, z3, z0c, 0, z0c, z2, zg, z2, z0c, z2, z3, z3, z3, z3, z3, z3, z3, 0, zp, z2, zg, z2, zp, z2, zp, z2, zp, z2, z2, z2, z3, z0c, z2, z2, z3, z3, zp, z2, z2], [z1, z1, z1, z1, 0, zf, 151559501826, 0, z5, z5, z5, z5, z8, z8, z8, 0, 371391533618, zf, z1, z1, z1, z1, z1, z1, z1, z1, z1, z1, z5, z5, z5, z0i, z0i, zf, 0, z5, z5, z5, z5, z5, z5, z5, z8, z8, z8, z8, zf, 0, z1, z1, z1, z1, z5, z5, z5, z5, z8], [z1, z1, z1, z1, ze, 0, zh, 151491606530, z5, z5, z5, z5, zh, 0, 0, ze, ze, 444706399042, z1, z1, z1, z1, z1, z1, z1, z1, z1, z1, zm, z5, z5, zm, ze, zm, zh, z5, z5, z5, z5, z5, z5, z5, ze, ze, zh, 0, ze, ze, z1, z1, z1, z1, zm, z5, z5, z5, ze], [z1, z1, z1, z1, 151575230466, zg, 0, zp, z5, z5, z5, z5, 515422958674, zp, 0, zp, 0, zg, z1, z1, z1, z1, z1, z1, z1, z1, z1, z1, z5, zl, z5, zg, zp, zl, zl, z5, z5, z5, z5, z5, z5, z5, zp, 0, zp, zp, zg, zp, z1, z1, z1, z1, zl, zl, z5, z5, zp], [z1, z1, z1, z1, 0, 151492589570, zo, 0, z5, z5, z5, z5, zo, 550185944418, zs, 0, zs, zs, z1, z1, z1, z1, z1, z1, z1, z1, z1, z1, z5, z5, z0b, 0, z0b, zo, z0b, z5, z5, z5, z5, z5, z5, z5, 0, zs, zo, zs, zs, zs, z1, z1, z1, z1, z5, z0b, z5, z5, zs], [z7, ze, 444540199746, zh, z4, z4, z4, z4, 0, zh, 224842448914, 0, z7, z7, z7, ze, ze, 0, z4, z4, z4, z7, z7, z7, ze, ze, zh, 0, z4, z4, z4, z4, z4, z4, z4, z7, z7, z7, z0h, z0h, zh, 0, z7, z7, z7, z7, ze, ze, z4, z4, z7, ze, z4, z4, z7, z7, z7], [z7, 0, zg, 515573429330, z4, z4, z4, z4, zg, 0, zp, 224791265298, z7, z7, z7, zp, 0, zg, z4, z4, z4, z7, z7, z7, zg, 0, zg, zg, z4, z4, z4, z4, z4, z4, z4, zk, z7, z7, zk, zg, zk, zp, z7, z7, z7, z7, zg, zp, z4, z4, z7, zg, z4, z4, zk, z7, z7], [z7, 0, 0, zo, z4, z4, z4, z4, 224858177554, zo, 0, zs, z7, z7, z7, 550067914082, zs, zs, z4, z4, z4, z7, z7, z7, 0, zs, zo, zs, z4, z4, z4, z4, z4, z4, z4, z7, zj, z7, zo, zs, zj, zj, z7, z7, z7, z7, zs, zs, z4, z4, z7, zs, z4, z4, zj, zj, z7], [z0, z0, z0, z0, z4, z4, z4, z4, 0, 224792248338, zr, 0, z7, z7, z7, zr, 508226511106, 0, z0, z0, z0, z0, z0, z0, z0, z0, z0, z0, z4, z4, z4, z4, z4, z4, z4, z7, z7, z0a, 0, z0a, zr, z0a, z7, z7, z7, z7, 0, zr, z0, z0, z0, z0, z4, z4, z7, z0a, z7], [0, z9, zg, 0, z9, zg, 515423941714, zp, z6, z6, z6, z6, 0, zp, 298125361442, z9, z9, zg, z9, zg, 0, z9, z0g, 0, z9, z9, zg, zg, z6, z6, z6, z9, z9, zg, zp, z6, z6, z6, z6, z6, z6, z6, z9, z9, z0g, zp, z9, z9, z9, zg, z9, z9, z6, z6, z6, z6, z9], [298090889506, z9, 0, zo, z9, 0, zo, 550201673058, z6, z6, z6, z6, zo, 0, zs, z9, z9, zs, z9, 0, zo, z9, zo, zs, z9, z9, zo, zs, z6, z6, z6, z9, z9, zo, zo, z6, z6, z6, z6, z6, z6, z6, zi, z9, zi, zi, z9, z9, z9, zo, z9, z9, z6, z6, z6, z6, zi], [z0, z0, z0, z0, z9, 0, 0, zr, z6, z6, z6, z6, 298141090082, zr, 0, z9, z9, 508325732610, z0, z0, z0, z0, z0, z0, z0, z0, z0, z0, z6, z6, z6, z9, z9, 0, zr, z6, z6, z6, z6, z6, z6, z6, z9, zq, zr, zq, z9, z9, z0, z0, z0, z0, z6, z6, z6, z6, zq], [z8, 371407721010, zf, zo, 0, zf, zo, 0, zf, zo, 550068897122, zs, z8, z8, z8, 0, zs, zf, 0, zf, zo, z8, z8, z8, zf, zs, zf, zf, zf, zo, 0, zf, z0f, zf, zo, z8, z8, z8, zf, zf, zo, zs, z8, z8, z8, z8, zf, z0f, zf, zf, z8, zf, zf, zo, z8, z8, z8], [z0, z0, z0, z0, 371390550578, zf, 0, zr, zf, 0, zr, 508225528066, z8, z8, z8, zr, 0, zf, z0, z0, z0, z0, z0, z0, z0, z0, z0, z0, zf, 0, zr, zf, zr, zf, zr, z8, z8, z8, zf, zf, zr, zr, z8, z8, z8, z8, zt, zt, z0, z0, z0, z0, zf, zr, z8, z8, z8], [z0, z0, z0, z0, ze, 444690670402, zh, zr, 0, zh, zr, 0, zh, zr, 508310003970, ze, ze, 0, z0, z0, z0, z0, z0, z0, z0, z0, z0, z0, 0, zh, zr, ze, ze, zh, zh, zh, zr, 0, zh, z0l, zh, zr, ze, ze, zh, zr, ze, ze, z0, z0, z0, z0, zh, zh, zh, zr, ze], [z1, zb, z1, z1, z3, z3, z3, z3, z5, z5, z5, z2, z8, z8, z2, 0, z2, z2, 0, zx, zx, zb, z1, z1, zb, zb, z1, z1, z3, z3, z3, z3, z3, z3, z3, z5, z5, z2, z5, z2, z5, z2, z8, z2, z8, z2, z2, z2, zx, zx, zb, zb, z3, z3, z5, z2, z2], [z1, z1, zc, z1, z3, z3, z3, z3, z5, z5, z5, z2, zh, 0, z2, ze, z2, z2, zx, 0, zx, z1, z1, z1, zc, z1, zc, zc, z3, z3, z3, z3, z3, z3, z3, z5, z5, z2, z5, z2, z5, z2, ze, z2, zh, z2, z2, z2, zx, zx, z1, zc, z3, z3, z5, z2, z2], [z1, z1, z1, z0c, z3, z3, z3, z3, z5, z5, z5, z2, 0, zp, z2, zp, z2, z2, zx, zx, 0, z1, z0c, z1, z1, z1, z0c, z1, z3, z3, z3, z3, z3, z3, z3, z5, z5, z2, z5, z2, z5, z2, zp, z2, zp, z2, z2, z2, zx, zx, z1, z1, z3, z3, z5, z2, z2], [zv, zb, zf, 0, z3, z3, z3, z3, z6, z6, z6, z2, z8, z8, z2, z9, z2, z2, zb, z3, z3, 0, zv, zv, zb, zb, zf, z2, z3, z3, z3, z3, z3, z3, z3, z6, z6, z2, z6, z2, z6, z2, z0e, z2, z8, z2, z2, z2, zb, z3, zv, zb, z3, z3, z6, z2, z2], [zv, z9, zg, z0c, z3, z3, z3, z3, z6, z6, z6, z2, z0g, zp, z2, z9, z2, z2, z3, z3, z0c, zv, 0, zv, z9, z2, z0c, z2, z3, z3, z3, z3, z3, z3, z3, z6, z6, z2, z6, z2, z6, z2, z9, z2, z0g, z2, z2, z2, z3, z0c, zv, z2, z3, z3, z6, z2, z2], [zv, z0, z0, z0, z3, z3, z3, z3, z6, z6, z6, z2, 0, zr, z2, z9, z2, z2, z0, z0, z0, zv, zv, 0, z0, z0k, z0, z0k, z3, z3, z3, z3, z3, z3, z3, z6, z6, z2, z6, z2, z6, z2, z9, z2, zr, z2, z2, z2, z0, z0, zv, z0k, z3, z3, z6, z2, z2], [z8, zb, zc, zh, z3, z3, z3, z3, zf, zh, 0, z2, z8, z8, z2, ze, z2, z2, zb, zc, z3, zb, z8, z2, 0, zb, zc, zc, z3, z3, z3, z3, z3, z3, z3, z8, z8, z2, zf, z2, zh, z2, z8, z2, z8, z2, z2, z2, zb, zc, zb, zb, z3, z3, z8, z2, z2], [z0, zb, z0, z0, z3, z3, z3, z3, zf, 0, zr, z2, z8, z8, z2, zr, z2, z2, zb, z0, z0, zb, z0, z0k, zb, 0, z0, z0k, z3, z3, z3, z3, z3, z3, z3, z8, z8, z2, zf, z2, zr, z2, z8, z2, z8, z2, z2, z2, zb, z0, zb, zb, z3, z3, z8, z2, z2], [0, ze, zc, z0c, z3, z3, z3, z3, zg, zh, zp, z2, zh, zp, z2, ze, z2, z2, z3, zc, z0c, ze, z0c, z2, zc, z2, 0, zc, z3, z3, z3, z3, z3, z3, z3, zh, zp, z2, z2b, z2, zh, z2, ze, z2, zh, z2, z2, z2, zc, zc, z2, zc, z3, z3, zh, z2, z2], [z0, z0, zc, z0, z3, z3, z3, z3, 0, zh, zr, z2, zh, zr, z2, ze, z2, z2, z0, zc, z0, z0, z0, z0k, zc, z0k, zc, 0, z3, z3, z3, z3, z3, z3, z3, zh, zr, z2, zh, z2, zh, z2, ze, z2, zh, z2, z2, z2, zc, zc, z0k, zc, z3, z3, zh, z2, z2], [z1, z1, z1, z1, z4, zm, z4, z4, z5, z5, z5, z5, z7, z7, z7, ze, ze, 0, z1, z1, z1, z1, z1, z1, z1, z1, z1, z1, 0, zw, zw, zm, z4, zm, z4, z5, z5, z5, z5, z5, z5, z5, z7, z7, z7, z7, ze, ze, z1, z1, z1, z1, zw, zw, z5, z5, z7], [z1, z1, z1, z1, z4, z4, zl, z4, z5, z5, z5, z5, z7, z7, z7, zp, 0, zg, z1, z1, z1, z1, z1, z1, z1, z1, z1, z1, zw, 0, zw, z4, z4, zl, zl, z5, z5, z5, z5, z5, z5, z5, z7, z7, z7, z7, zg, zp, z1, z1, z1, z1, zw, zw, z5, z5, z7], [z1, z1, z1, z1, z4, z4, z4, z0b, z5, z5, z5, z5, z7, z7, z7, 0, zs, zs, z1, z1, z1, z1, z1, z1, z1, z1, z1, z1, zw, zw, 0, z4, z0b, z4, z0b, z5, z5, z5, z5, z5, z5, z5, z7, z7, z7, z7, zs, zs, z1, z1, z1, z1, zw, zw, z5, z5, z7], [z1, z1, z1, z1, z0i, zm, zh, 0, z5, z5, z5, z5, z8, z8, z8, ze, ze, zf, z1, z1, z1, z1, z1, z1, z1, z1, z1, z1, zm, z5, z5, 0, z0i, zm, zh, z5, z5, z5, z5, z5, z5, z5, z8, z8, z8, z8, z1x, ze, z1, z1, z1, z1, zm, z5, z5, z5, z8], [z1, z1, z1, z1, z0i, zf, zo, z0b, z5, z5, z5, z5, z8, z8, z8, z0f, zs, zf, z1, z1, z1, z1, z1, z1, z1, z1, z1, z1, z5, z5, z0b, z0i, 0, zf, z0b, z5, z5, z5, z5, z5, z5, z5, z8, z8, z8, z8, zf, z0f, z1, z1, z1, z1, z5, z0b, z5, z5, z8], [z1, z1, z1, z1, ze, zm, zl, zp, z5, z5, z5, z5, zh, zp, 0, ze, ze, zg, z1, z1, z1, z1, z1, z1, z1, z1, z1, z1, zm, zl, z5, zm, ze, 0, zl, z5, z5, z5, z5, z5, z5, z5, ze, ze, zh, zp, ze, ze, z1, z1, z1, z1, zm, zl, z5, z5, ze], [z1, z1, z1, z1, 0, zg, zl, z0b, z5, z5, z5, z5, zo, zp, zs, zp, zs, zg, z1, z1, z1, z1, z1, z1, z1, z1, z1, z1, z5, zl, z0b, zg, z0b, zl, 0, z5, z5, z5, z5, z5, z5, z5, zp, zs, z2a, zp, zg, zp, z1, z1, z1, z1, zl, zl, z5, z5, zp], [z7, z9, zg, 0, z4, z4, z4, z4, z6, zk, z6, z6, z7, z7, z7, z9, z9, zg, z4, z4, z4, z7, z7, z7, z9, z9, zg, zg, z4, z4, z4, z4, z4, z4, z4, 0, zu, zu, zk, z6, zk, z6, z7, z7, z7, z7, z9, z9, z4, z4, z7, z9, z4, z4, zu, zu, z7], [z7, z9, 0, zo, z4, z4, z4, z4, z6, z6, zj, z6, z7, z7, z7, z9, z9, zs, z4, z4, z4, z7, z7, z7, z9, z9, zo, zs, z4, z4, z4, z4, z4, z4, z4, zu, 0, zu, z6, z6, zj, zj, z7, z7, z7, z7, z9, z9, z4, z4, z7, z9, z4, z4, zu, zu, z7], [z0, z0, z0, z0, z4, z4, z4, z4, z6, z6, z6, z0a, z7, z7, z7, z9, z9, 0, z0, z0, z0, z0, z0, z0, z0, z0, z0, z0, z4, z4, z4, z4, z4, z4, z4, zu, zu, 0, z6, z0a, z6, z0a, z7, z7, z7, z7, z9, z9, z0, z0, z0, z0, z4, z4, zu, zu, z7], [z7, ze, zg, zh, z4, z4, z4, z4, z0h, zk, zp, 0, z7, z7, z7, ze, ze, zg, z4, z4, z4, z7, z7, z7, ze, ze, z2b, zg, z4, z4, z4, z4, z4, z4, z4, zk, z7, z7, 0, z0h, zk, zp, z7, z7, z7, z7, ze, ze, z4, z4, z7, ze, z4, z4, zk, z7, z7], [z0, z0, z0, z0, z4, z4, z4, z4, z0h, zh, zr, z0a, z7, z7, z7, ze, ze, z0l, z0, z0, z0, z0, z0, z0, z0, z0, z0, z0, z4, z4, z4, z4, z4, z4, z4, z7, z7, z0a, z0h, 0, zh, z0a, z7, z7, z7, z7, ze, ze, z0, z0, z0, z0, z4, z4, z7, z0a, z7], [z7, 0, zg, zo, z4, z4, z4, z4, zg, zk, zj, zs, z7, z7, z7, zp, zs, zg, z4, z4, z4, z7, z7, z7, zg, zs, zg, zg, z4, z4, z4, z4, z4, z4, z4, zk, zj, z7, zk, zg, 0, zj, z7, z7, z7, z7, zg, zp, z4, z4, z7, zg, z4, z4, zk, zj, z7], [z0, z0, z0, z0, z4, z4, z4, z4, 0, zo, zj, z0a, z7, z7, z7, zr, zs, zs, z0, z0, z0, z0, z0, z0, z0, z0, z0, z0, z4, z4, z4, z4, z4, z4, z4, z7, zj, z0a, zo, z0a, zj, 0, z7, z7, z7, z7, zs, z1z, z0, z0, z0, z0, z4, z4, zj, zj, z7], [z8, z9, zf, zo, z9, zf, zo, 0, z6, z6, z6, z6, z8, zi, z8, z9, z9, zf, z9, zf, zo, z0e, z8, z8, z9, z9, zf, zf, z6, z6, z6, z9, z9, zf, zo, z6, z6, z6, z6, z6, z6, z6, 0, z0e, zi, zi, z9, z9, z9, zf, z0e, z9, z6, z6, z6, z6, z0e], [z0, z0, z0, z0, z9, zf, 0, zr, z6, z6, z6, z6, z8, z8, zq, z9, z9, zf, z0, z0, z0, z0, z0, z0, z0, z0, z0, z0, z6, z6, z6, z9, z9, zf, zr, z6, z6, z6, z6, z6, z6, z6, z0e, 0, z8, zq, z9, z9, z0, z0, z0, z0, z6, z6, z6, z6, z0e], [0, z9, zg, zo, z9, zg, zo, zp, z6, z6, z6, z6, z0g, zi, zs, z9, z9, zg, z9, zg, zo, z9, z0g, zs, z9, z9, zg, zg, z6, z6, z6, z9, z9, zg, z2a, z6, z6, z6, z6, z6, z6, z6, zi, z9, 0, zi, z9, z9, z9, zg, z9, z9, z6, z6, z6, z6, zi], [z0, z0, z0, z0, z9, 0, zo, zr, z6, z6, z6, z6, zo, zi, zq, z9, z9, zs, z0, z0, z0, z0, z0, z0, z0, z0, z0, z0, z6, z6, z6, z9, z9, zo, zo, z6, z6, z6, z6, z6, z6, z6, zi, zq, zi, 0, z9, z9, z0, z0, z0, z0, z6, z6, z6, z6, zi], [z0, z0, z0, z0, ze, zf, zh, zr, zf, zh, zr, 0, z8, z8, z8, ze, zt, zf, z0, z0, z0, z0, z0, z0, z0, z0, z0, z0, zf, zh, zr, z1x, ze, zf, zh, z8, z8, z8, zf, zf, zh, zr, z8, z8, z8, z8, 0, zt, z0, z0, z0, z0, zf, zh, z8, z8, z8], [z0, z0, z0, z0, 0, zf, zo, zr, zf, zo, zr, zs, z8, z8, z8, z0f, zt, zf, z0, z0, z0, z0, z0, z0, z0, z0, z0, z0, zf, zo, zr, zf, z0f, zf, zo, z8, z8, z8, zf, zf, zo, z1z, z8, z8, z8, z8, zt, 0, z0, z0, z0, z0, zf, zo, z8, z8, z8], [z1, zb, zc, z1, z3, z3, z3, z3, z5, z5, z5, z2, z8, z8, z2, ze, z2, z2, zx, zx, zx, zb, z1, z1, zb, zb, zc, zc, z3, z3, z3, z3, z3, z3, z3, z5, z5, z2, z5, z2, z5, z2, z8, z2, z8, z2, z2, z2, 0, zx, zb, zb, z3, z3, z5, z2, z2], [z1, z1, zc, z0c, z3, z3, z3, z3, z5, z5, z5, z2, zh, zp, z2, ze, z2, z2, zx, zx, zx, z1, z0c, z1, zc, z1, zc, zc, z3, z3, z3, z3, z3, z3, z3, z5, z5, z2, z5, z2, z5, z2, ze, z2, zh, z2, z2, z2, zx, 0, z1, zc, z3, z3, z5, z2, z2], [zv, zb, z0, z0, z3, z3, z3, z3, z6, z6, z6, z2, z8, z8, z2, z9, z2, z2, zb, z0, z0, zv, zv, zv, zb, zb, z0, z0k, z3, z3, z3, z3, z3, z3, z3, z6, z6, z2, z6, z2, z6, z2, z0e, z2, z8, z2, z2, z2, zb, z0, 0, zb, z3, z3, z6, z2, z2], [z0, zb, zc, z0, z3, z3, z3, z3, zf, zh, zr, z2, z8, z8, z2, ze, z2, z2, zb, zc, z0, zb, z0, z0k, zb, zb, zc, zc, z3, z3, z3, z3, z3, z3, z3, z8, z8, z2, zf, z2, zh, z2, z8, z2, z8, z2, z2, z2, zb, zc, zb, 0, z3, z3, z8, z2, z2], [z1, z1, z1, z1, z4, zm, zl, z4, z5, z5, z5, z5, z7, z7, z7, ze, ze, zg, z1, z1, z1, z1, z1, z1, z1, z1, z1, z1, zw, zw, zw, zm, z4, zm, zl, z5, z5, z5, z5, z5, z5, z5, z7, z7, z7, z7, ze, ze, z1, z1, z1, z1, 0, zw, z5, z5, z7], [z1, z1, z1, z1, z4, z4, zl, z0b, z5, z5, z5, z5, z7, z7, z7, zp, zs, zg, z1, z1, z1, z1, z1, z1, z1, z1, z1, z1, zw, zw, zw, z4, z0b, zl, zl, z5, z5, z5, z5, z5, z5, z5, z7, z7, z7, z7, zg, zp, z1, z1, z1, z1, zw, 0, z5, z5, z7], [z7, z9, zg, zo, z4, z4, z4, z4, z6, zk, zj, z6, z7, z7, z7, z9, z9, zg, z4, z4, z4, z7, z7, z7, z9, z9, zg, zg, z4, z4, z4, z4, z4, z4, z4, zu, zu, zu, zk, z6, zk, zj, z7, z7, z7, z7, z9, z9, z4, z4, z7, z9, z4, z4, 0, zu, z7], [z0, z0, z0, z0, z4, z4, z4, z4, z6, z6, zj, z0a, z7, z7, z7, z9, z9, zs, z0, z0, z0, z0, z0, z0, z0, z0, z0, z0, z4, z4, z4, z4, z4, z4, z4, zu, zu, zu, z6, z0a, zj, zj, z7, z7, z7, z7, z9, z9, z0, z0, z0, z0, z4, z4, zu, 0, z7], [z0, z0, z0, z0, z9, zf, zo, zr, z6, z6, z6, z6, z8, zi, zq, z9, z9, zf, z0, z0, z0, z0, z0, z0, z0, z0, z0, z0, z6, z6, z6, z9, z9, zf, zo, z6, z6, z6, z6, z6, z6, z6, z0e, z0e, zi, zi, z9, z9, z0, z0, z0, z0, z6, z6, z6, z6, 0]]
else
[[0, 0, 0, 0, 0, z2f, 0, 0, 0, 0, z2d, 0, 0, 0, 0, 0, 0, 0, 0, z3t, 0, zv, zv, zv, 0, 0, 0, 0, 0, 0, 0, z2f, 0, 0, 0, 0, z4c, 0, 0, 0, 0, z2d, 0, 0, 0, 0, 0, 0, z3t, 0, zv, 0, 0, 0, 0, z4c, 0], [0, 0, 0, 0, 0, 0, z0s, 0, z2t, 0, 0, z2p, 0, z0q, 0, 0, 0, 0, zb, 0, z3q, zb, 0, 0, zb, zb, 0, 0, z2t, 0, 0, 0, 0, z0s, 0, 0, 0, z2p, 0, 0, 0, 0, z4d, 0, 0, z0q, 0, 0, zb, z3q, zb, zb, 0, 0, 0, 0, z4d], [0, 0, 0, 0, 0, 0, 0, z0o, 0, z1v, 0, 0, 0, 0, z1o, z0p, 0, 0, 0, zc, 0, 0, 0, z1o, zc, 0, zc, zc, 0, z1v, 0, 0, 0, 0, z0o, 0, 0, 0, z1v, 0, 0, 0, 0, z1o, 0, 0, 0, z0p, zc, zc, z1o, zc, z1v, 0, 0, 0, 0], [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, z1u, 0, 0, 0, 0, 0, z1j, 0, 0, 0, z0c, 0, z0c, 0, 0, z1j, z0c, 0, 0, 0, z1u, 0, 0, 0, 0, 0, 0, 0, 0, 0, z1u, 0, 0, 0, 0, 0, z1j, 0, 0, z0c, 0, z1j, 0, z1u, 0, 0, 0], [0, 0, 0, 0, 0, 0, 0, 0, 0, z1s, 0, 0, 0, 0, z2c, 0, 0, 0, z0i, 0, 0, 0, 0, z2c, 0, 0, 0, 0, 0, z1s, 0, z0i, z0i, 0, 0, 0, 0, 0, z1s, 0, 0, 0, 0, z3z, 0, 0, 0, 0, z0i, 0, z3z, 0, z1s, 0, 0, 0, 0], [z2o, 0, 0, 0, 0, 0, 0, 0, 0, 0, z1q, 0, z2s, 0, 0, 0, z0n, 0, 0, zm, 0, z2o, 0, 0, 0, z0n, 0, 0, zm, 0, z1q, zm, 0, zm, 0, z2s, 0, 0, 0, 0, z1q, 0, 0, 0, 0, 0, z4a, 0, zm, zm, 0, z4a, zm, z1q, 0, 0, 0], [0, z1k, 0, 0, 0, 0, 0, 0, 0, 0, 0, z2n, 0, z1t, 0, 0, 0, z0m, z1k, 0, zl, 0, 0, 0, z1k, 0, 0, z0m, 0, zl, 0, 0, 0, zl, zl, 0, z1t, 0, 0, 0, 0, z2n, 0, 0, z1t, 0, 0, 0, z1k, zl, 0, 0, zl, zl, z1t, 0, 0], [0, 0, z1g, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, z2h, 0, 0, 0, 0, z1g, 0, 0, 0, 0, 0, 0, z1g, 0, 0, 0, z0b, 0, z0b, 0, z0b, 0, 0, z2h, 0, 0, 0, 0, 0, 0, 0, z4b, 0, 0, 0, z1g, 0, 0, 0, z0b, 0, z4b, 0], [0, z2k, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, z1p, 0, 0, 0, 0, z2k, 0, 0, 0, 0, 0, z3v, 0, 0, 0, z0h, 0, 0, 0, 0, 0, 0, 0, z1p, 0, z0h, z0h, 0, 0, 0, 0, z1p, 0, 0, 0, z3v, 0, 0, 0, z0h, 0, z1p, 0, 0], [0, 0, z1d, 0, z1a, 0, 0, 0, 0, 0, 0, 0, 0, 0, z1m, z2r, 0, 0, 0, z1d, 0, 0, 0, 0, 0, 0, z3w, 0, 0, zk, 0, z1a, 0, 0, 0, zk, 0, z1m, zk, 0, zk, 0, z2r, 0, 0, z1m, 0, 0, 0, z3w, 0, 0, zk, zk, zk, z1m, 0], [z2m, 0, 0, z1c, 0, z0y, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, z0z, 0, 0, 0, z1c, 0, 0, z2m, 0, 0, 0, 0, z3o, 0, zj, 0, 0, z0y, 0, 0, zj, 0, 0, 0, zj, zj, 0, z0z, 0, 0, 0, z3y, 0, 0, 0, 0, z3o, zj, zj, zj, z3y], [0, z2g, 0, 0, 0, 0, z2e, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, z2g, 0, 0, 0, z3x, 0, 0, 0, z3m, 0, 0, 0, 0, z2e, 0, 0, z0a, 0, z0a, 0, z0a, 0, 0, 0, 0, 0, 0, 0, 0, z3x, 0, 0, z3m, 0, z0a, 0], [0, 0, 0, 0, 0, z2j, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, z1l, 0, 0, 0, 0, 0, z0g, 0, 0, 0, 0, 0, z2j, 0, 0, 0, 0, z3r, 0, z0g, 0, 0, 0, 0, 0, 0, 0, z1l, z0g, 0, 0, z1l, 0, 0, 0, 0, z3r, 0, z0g, 0, z1l], [0, z1i, 0, 0, 0, 0, z1b, 0, z0x, 0, 0, 0, 0, 0, 0, 0, 0, z0v, 0, 0, 0, z1i, 0, 0, 0, z1i, 0, 0, 0, z1b, 0, 0, 0, 0, z3s, 0, zi, 0, z0x, 0, 0, 0, zi, 0, zi, zi, z0v, 0, 0, 0, z1i, 0, 0, z3s, zi, zi, zi], [0, 0, z0w, 0, z2l, 0, 0, z2q, 0, z0u, 0, 0, 0, 0, 0, 0, 0, 0, z2l, 0, 0, 0, 0, zq, z0w, 0, 0, z3u, 0, 0, z2q, 0, 0, 0, 0, z3n, 0, zq, 0, 0, z0u, 0, 0, zq, 0, zq, 0, 0, 0, 0, zq, z3u, 0, 0, z3n, zq, zq], [0, 0, z1h, 0, 0, 0, 0, 0, 0, z2i, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, z1h, 0, 0, z1h, 0, 0, 0, 0, z0f, 0, 0, z2i, 0, 0, 0, 0, z3p, 0, z0f, 0, 0, 0, 0, z0f, 0, 0, 0, z1h, 0, 0, z3p, 0, z0f], [0, 0, 0, z0r, 0, z1f, 0, 0, 0, 0, z1r, 0, z0t, 0, 0, 0, 0, 0, 0, z1f, 0, 0, 0, 0, 0, zt, z0r, 0, 0, 0, 0, z1f, 0, 0, 0, 0, z1r, 0, 0, 0, 0, z1r, 0, zt, z0t, 0, zt, zt, z1f, 0, zt, zt, 0, 0, 0, z1r, zt], [0, 0, 0, 0, 0, 0, z1e, 0, 0, 0, 0, 0, 0, z1n, 0, 0, 0, 0, 0, 0, z1e, 0, 0, 0, 0, 0, 0, z0l, 0, 0, 0, 0, 0, z1e, 0, 0, 0, 0, 0, z0l, 0, 0, z1n, 0, 0, z1n, z0l, 0, 0, z1e, 0, z0l, 0, 0, 0, 0, z1n], [0, zb, 0, 0, z0i, 0, z0s, 0, z2t, 0, 0, 0, 0, 0, z2c, 0, 0, 0, 0, zx, zx, zb, 0, z2c, zb, zb, 0, 0, z2t, 0, 0, z0i, z0i, z0s, 0, 0, 0, 0, 0, 0, 0, 0, 0, z3z, 0, 0, 0, 0, zx, zx, zb, zb, 0, 0, 0, 0, 0], [z3b, 0, zc, 0, 0, zm, 0, z0o, 0, z1v, 0, 0, 0, 0, 0, 0, z0n, 0, zx, 0, zx, z3b, 0, 0, zc, z0n, zc, zc, zm, z1v, 0, zm, 0, zm, z0o, 0, 0, 0, z1v, 0, 0, 0, 0, 0, 0, 0, z4a, 0, zx, zx, 0, zc, zm, 0, 0, 0, 0], [0, z2y, 0, z0c, 0, 0, zl, 0, 0, 0, z1u, 0, 0, 0, 0, 0, 0, z0m, zx, zx, 0, 0, z0c, 0, z2y, 0, z0c, z0m, 0, zl, z1u, 0, 0, zl, zl, 0, 0, 0, 0, 0, z1u, 0, 0, 0, 0, 0, 0, 0, zx, zx, 0, 0, zl, zl, 0, 0, 0], [zv, zb, 0, 0, 0, z2f, 0, 0, 0, 0, 0, z2p, 0, z0q, 0, 0, 0, 0, zb, z3t, 0, 0, zv, zv, zb, zb, 0, 0, 0, 0, 0, z2f, 0, 0, 0, 0, 0, z2p, 0, 0, 0, 0, z0e, z0e, 0, z0q, 0, 0, zb, 0, zv, zb, 0, 0, 0, 0, z0e], [zv, 0, 0, z0c, 0, 0, 0, 0, 0, 0, 0, 0, z0g, 0, 0, 0, 0, 0, 0, 0, z0c, zv, 0, zv, 0, 0, z0c, 0, 0, 0, 0, 0, 0, 0, 0, z0g, 0, 0, 0, 0, 0, 0, 0, 0, z0g, 0, 0, 0, 0, z0c, zv, 0, 0, 0, z0g, 0, 0], [zv, 0, z0w, 0, z2l, 0, 0, 0, 0, 0, z2d, 0, 0, 0, zq, 0, 0, 0, z2l, 0, 0, zv, zv, 0, z0w, z0k, 0, z0k, 0, 0, 0, 0, 0, 0, 0, 0, z4c, zq, 0, 0, 0, z2d, 0, zq, 0, zq, 0, 0, 0, 0, zv, z0k, 0, 0, 0, zq, zq], [0, zb, zc, 0, 0, 0, z0s, 0, z3d, 0, 0, 0, 0, 0, z1o, z0p, 0, 0, zb, zc, z3q, zb, 0, z1o, 0, zb, zc, zc, z3d, 0, 0, z1x, 0, z0s, 0, 0, 0, 0, 0, 0, 0, 0, 0, z1o, 0, 0, z1x, z0p, zb, zc, zb, zb, 0, 0, 0, 0, 0], [0, zb, 0, z0r, 0, z1f, 0, 0, 0, 0, 0, z3f, 0, z0q, 0, 0, zt, 0, zb, z1f, 0, zb, 0, z0k, zb, 0, z0r, z0k, 0, 0, 0, z1f, 0, 0, 0, 0, 0, z3f, 0, 0, 0, 0, z4d, zt, 0, z0q, zt, zt, zb, 0, zb, zb, 0, 0, 0, 0, zt], [0, 0, zc, z0c, 0, 0, 0, z0o, 0, z3e, 0, 0, 0, 0, 0, 0, z1j, 0, 0, zc, z0c, 0, z0c, 0, zc, z1j, 0, zc, 0, z3e, 0, 0, 0, z2b, z0o, 0, 0, 0, z2b, 0, 0, 0, 0, 0, 0, 0, z1j, 0, zc, zc, 0, zc, z2b, 0, 0, 0, 0], [0, 0, zc, 0, 0, 0, z1e, 0, 0, 0, 0, 0, 0, 0, z3c, z0p, 0, z0l, 0, zc, z1e, 0, 0, z0k, zc, z0k, zc, 0, 0, 0, 0, 0, 0, z1e, 0, 0, 0, 0, 0, z0l, 0, 0, 0, z3c, 0, 0, z0l, z0p, zc, zc, z0k, zc, 0, 0, 0, 0, 0], [0, z2k, 0, 0, 0, zm, 0, 0, z0h, 0, z2w, 0, z2s, 0, 0, 0, 0, 0, z2k, zm, 0, 0, 0, 0, z3v, 0, 0, 0, 0, zw, zw, zm, 0, zm, 0, z2s, 0, 0, z0h, z0h, z2w, 0, 0, 0, 0, 0, 0, 0, zm, zm, 0, 0, zw, zw, 0, 0, 0], [0, 0, z1d, 0, z1a, 0, zl, 0, 0, zk, 0, z2u, 0, z1t, 0, 0, 0, 0, 0, z1d, zl, 0, 0, 0, 0, 0, z3w, 0, zw, 0, zw, z1a, 0, zl, zl, zk, z1t, 0, zk, 0, zk, z2u, 0, 0, z1t, 0, 0, 0, 0, zl, 0, 0, zw, zw, zk, 0, 0], [0, 0, 0, z1c, 0, z0y, 0, z0b, 0, 0, zj, 0, 0, 0, z2h, 0, 0, 0, 0, 0, z1c, 0, 0, 0, 0, 0, 0, 0, zw, zw, 0, 0, z0b, z0y, z0b, 0, zj, z2h, 0, 0, zj, zj, 0, 0, 0, z4b, 0, 0, 0, 0, 0, 0, zw, zw, zj, zj, 0], [z2o, 0, 0, 0, z0i, zm, 0, 0, 0, z1s, 0, 0, 0, 0, 0, 0, z0n, 0, z0i, zm, 0, z2o, 0, 0, z1x, z0n, 0, 0, zm, z1s, 0, 0, z0i, zm, 0, 0, 0, 0, z1s, 0, 0, 0, 0, 0, 0, 0, z1x, 0, z0i, zm, 0, z1x, zm, 0, 0, 0, 0], [0, 0, 0, 0, z0i, 0, 0, z0b, 0, 0, 0, 0, 0, 0, 0, z0f, 0, 0, z0i, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, z0b, z0i, 0, 0, z0b, 0, 0, 0, 0, 0, 0, 0, z0f, 0, 0, 0, 0, z0f, z0i, 0, 0, 0, 0, z0b, 0, 0, z0f], [0, z1k, 0, 0, 0, zm, zl, 0, 0, 0, z1q, 0, z2z, 0, 0, 0, 0, z0m, z1k, zm, zl, 0, 0, 0, z1k, 0, z2b, z0m, zm, zl, z1q, zm, 0, 0, zl, z2z, 0, 0, z2b, 0, z1q, 0, 0, 0, 0, 0, 0, 0, zm, zm, 0, 0, zm, zl, 0, 0, 0], [0, 0, z1g, 0, 0, 0, zl, z0b, 0, 0, 0, z2n, 0, z3a, 0, 0, 0, 0, 0, z1g, zl, 0, 0, 0, 0, 0, z1g, 0, 0, zl, z0b, 0, z0b, zl, 0, 0, z3a, 0, 0, 0, z2a, z2n, 0, 0, z2a, 0, 0, 0, 0, zl, 0, 0, zl, zl, z2a, 0, 0], [0, 0, 0, 0, 0, z2j, 0, 0, 0, zk, 0, 0, z0g, 0, z2v, z2r, 0, 0, 0, 0, 0, 0, z0g, 0, 0, 0, 0, 0, z2j, zk, 0, 0, 0, z3r, 0, 0, zu, zu, zk, 0, zk, 0, z2r, 0, z0g, z2v, 0, 0, 0, 0, 0, 0, zk, zk, zu, zu, 0], [z3k, 0, 0, 0, 0, 0, z1b, 0, z0x, 0, zj, 0, 0, zi, 0, 0, z0z, 0, 0, 0, 0, 0, 0, z3k, 0, 0, 0, 0, 0, z1b, zj, 0, 0, 0, z3s, zu, 0, zu, z0x, 0, zj, zj, zi, z0z, zi, zi, 0, z3y, 0, 0, 0, 0, 0, zj, zu, zu, zi], [0, z2g, 0, 0, 0, 0, 0, z2q, 0, z0u, 0, z0a, 0, 0, zq, 0, 0, 0, 0, 0, 0, z2g, 0, zq, 0, z3x, 0, 0, 0, 0, z2q, 0, 0, 0, 0, zu, zu, 0, 0, z0a, z0u, z0a, 0, zq, 0, zq, 0, 0, 0, 0, zq, 0, 0, 0, zu, zu, zq], [0, 0, z1d, 0, z1a, 0, 0, 0, z0h, zk, 0, 0, 0, z1p, 0, 0, 0, 0, 0, z1d, 0, 0, 0, 0, 0, 0, z2b, 0, z0h, zk, 0, z1a, 0, z2b, 0, zk, z1p, 0, 0, z0h, zk, 0, 0, 0, z1p, 0, 0, 0, 0, z2b, 0, 0, z0h, zk, zk, 0, 0], [0, 0, 0, 0, 0, 0, 0, 0, z0h, 0, 0, z0a, 0, 0, 0, 0, 0, z0l, 0, 0, 0, 0, 0, 0, 0, 0, 0, z0l, z0h, 0, 0, 0, 0, 0, 0, 0, 0, z0a, z0h, 0, 0, z0a, 0, 0, 0, 0, z0l, 0, 0, 0, 0, z0l, z0h, 0, 0, z0a, 0], [0, 0, 0, z1c, 0, z0y, 0, 0, 0, zk, zj, 0, 0, 0, z1m, z2x, 0, 0, 0, 0, z1c, 0, 0, 0, 0, 0, 0, 0, z3o, zk, zj, 0, 0, z0y, z2a, zk, zj, z1m, zk, 0, 0, zj, z2x, 0, z2a, z1m, 0, 0, 0, 0, 0, 0, zk, zk, zk, zj, 0], [z2m, 0, 0, 0, 0, 0, z2e, 0, 0, 0, zj, z0a, 0, 0, 0, 0, z0z, 0, 0, 0, 0, 0, 0, z2m, 0, 0, 0, 0, 0, z3m, zj, 0, 0, 0, z2e, 0, zj, z0a, 0, z0a, zj, 0, 0, z0z, 0, z1z, 0, z1z, 0, 0, 0, 0, 0, zj, zj, zj, z1z], [0, z3l, 0, 0, 0, 0, 0, 0, 0, z2i, 0, 0, 0, zi, 0, z0f, 0, z0v, 0, 0, 0, z0e, 0, 0, 0, z3l, 0, 0, 0, 0, 0, 0, z0f, 0, 0, z2i, zi, 0, 0, 0, z3p, 0, 0, z0e, zi, zi, z0v, z0f, 0, 0, z0e, 0, 0, 0, zi, zi, z0e], [0, 0, z0w, 0, z3h, 0, 0, 0, 0, 0, z1r, 0, z0t, 0, zq, 0, zt, 0, z3h, 0, 0, z0e, 0, zq, z0w, zt, 0, z3u, 0, 0, 0, 0, 0, 0, 0, 0, z1r, zq, 0, 0, 0, z1r, z0e, 0, z0t, zq, zt, zt, 0, 0, z0e, zt, 0, 0, 0, zq, z0e], [0, 0, 0, 0, 0, 0, z1b, 0, z0x, 0, 0, 0, z0g, zi, 0, 0, z1l, 0, 0, 0, 0, 0, z0g, 0, 0, 0, 0, 0, 0, z1b, 0, 0, 0, 0, z2a, z0g, zi, 0, z0x, 0, z2a, 0, zi, z1l, 0, zi, 0, z1l, 0, 0, 0, 0, 0, z2a, z0g, zi, zi], [0, z1i, 0, 0, 0, 0, 0, z3j, 0, z0u, 0, 0, 0, zi, zq, 0, 0, z0v, 0, 0, 0, z1i, 0, zq, 0, z1i, 0, 0, 0, 0, z3j, 0, 0, 0, 0, z3n, zi, zq, 0, 0, z0u, z1z, zi, zq, zi, 0, z0v, z1z, 0, 0, zq, 0, 0, 0, zi, zi, zi], [0, 0, 0, z0r, 0, z3i, 0, 0, 0, 0, 0, 0, 0, z1n, 0, 0, zt, z0l, 0, z3i, 0, 0, 0, 0, z1x, zt, z0r, z0l, 0, 0, 0, z1x, 0, 0, 0, 0, 0, 0, 0, z0l, 0, 0, z1n, zt, 0, z1n, 0, zt, z1x, 0, zt, z1x, 0, 0, 0, 0, zt], [0, 0, z1h, 0, 0, 0, 0, 0, 0, 0, z3g, 0, z0t, 0, 0, z0f, zt, 0, 0, 0, 0, 0, 0, 0, z1h, zt, 0, z1h, 0, 0, 0, 0, z0f, 0, 0, 0, z3g, 0, 0, 0, 0, z1z, z0f, zt, z0t, z1z, zt, 0, 0, 0, zt, zt, 0, 0, 0, z1z, z0f], [z3b, zb, zc, 0, z0i, zm, z0s, 0, z3d, 0, 0, 0, 0, 0, 0, 0, z0n, 0, zx, zx, zx, zb, 0, 0, zb, zb, zc, zc, zm, 0, 0, z0i, z0i, zm, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, z1x, 0, 0, zx, zb, zb, zm, 0, 0, 0, 0], [0, z2y, zc, z0c, 0, zm, zl, z0o, 0, z3e, 0, 0, 0, 0, 0, 0, 0, z0m, zx, zx, zx, 0, z0c, 0, zc, 0, zc, zc, zm, zl, 0, zm, 0, zm, zl, 0, 0, 0, z2b, 0, 0, 0, 0, 0, 0, 0, 0, 0, zx, 0, 0, zc, zm, zl, 0, 0, 0], [zv, zb, z0w, 0, z3h, 0, 0, 0, 0, 0, 0, z3f, 0, z0q, zq, 0, zt, 0, zb, 0, 0, zv, zv, zv, zb, zb, 0, z0k, 0, 0, 0, 0, 0, 0, 0, 0, 0, zq, 0, 0, 0, 0, z0e, z0e, 0, zq, zt, zt, zb, 0, 0, zb, 0, 0, 0, zq, z0e], [0, zb, zc, z0r, 0, z3i, 0, 0, 0, 0, 0, 0, 0, 0, z3c, z0p, zt, z0l, zb, zc, 0, zb, 0, z0k, zb, zb, zc, zc, 0, 0, 0, z1x, 0, 0, 0, 0, 0, 0, 0, z0l, 0, 0, 0, zt, 0, 0, z1x, zt, zb, zc, zb, 0, 0, 0, 0, 0, zt], [0, 0, z1d, 0, z1a, zm, zl, 0, z0h, zk, z2w, 0, z2z, 0, 0, 0, 0, 0, 0, zm, zl, 0, 0, 0, 0, 0, z2b, 0, zw, zw, zw, zm, 0, zm, zl, zk, 0, 0, z0h, z0h, zk, 0, 0, 0, 0, 0, 0, 0, zm, zm, 0, 0, 0, zw, zk, 0, 0], [0, 0, 0, z1c, 0, z0y, zl, z0b, 0, zk, zj, z2u, 0, z3a, 0, 0, 0, 0, 0, 0, zl, 0, 0, 0, 0, 0, 0, 0, zw, zw, zw, 0, z0b, zl, zl, zk, zj, 0, zk, 0, zk, zj, 0, 0, z2a, 0, 0, 0, 0, zl, 0, 0, zw, 0, zk, zj, 0], [0, 0, 0, 0, 0, 0, z1b, 0, z0x, zk, zj, 0, z0g, zi, z2v, z2x, 0, 0, 0, 0, 0, 0, z0g, 0, 0, 0, 0, 0, 0, zk, zj, 0, 0, 0, z2a, zu, zu, zu, zk, 0, zk, zj, zi, 0, z0g, zi, 0, 0, 0, 0, 0, 0, zk, zk, 0, zu, zi], [z3k, 0, 0, 0, 0, 0, 0, z3j, 0, z0u, zj, z0a, 0, zi, zq, 0, z0z, 0, 0, 0, 0, 0, 0, zq, 0, 0, 0, 0, 0, 0, zj, 0, 0, 0, 0, zu, zu, zu, 0, z0a, zj, zj, zi, zq, zi, zi, 0, z1z, 0, 0, zq, 0, 0, zj, zu, 0, zi], [0, z3l, 0, 0, 0, 0, 0, 0, 0, 0, z3g, 0, z0t, zi, zq, z0f, zt, z0v, 0, 0, 0, z0e, 0, zq, 0, zt, 0, 0, 0, 0, 0, 0, z0f, 0, 0, 0, zi, zq, 0, 0, 0, z1z, z0e, z0e, zi, zi, zt, z0f, 0, 0, z0e, zt, 0, 0, zi, zi, 0]]

def singleTest (m : Nat) : Bool :=
  witnessOK (Single m) (m==0 || masks.contains m) (singleW.getD m 0)

def pairTest (i j : Nat) (e : Bool) : Bool :=
  fastWitnessOK (doubleRaw (masks.getD i 0) (masks.getD j 0) e)
    ((i==j) || (okPair i j && (!e || mayEdge i j)))
    (((doubleW e).getD i []).getD j 0)


theorem singleTests : (List.range 512).all singleTest = true := by decide

def pairRange (i : Nat) : Bool :=
  (List.range 57).all fun j => pairTest i j false && pairTest i j true


end Graffiti133C9
namespace Graffiti133C9
open SimpleGraph Graffiti133 Graffiti133NoFive Graffiti133P8Heawood Graffiti133Eighth

def profileMask (i : Fin 57) : Nat := masks.getD i.val 0
def profileContacts (i : Fin 57) : Finset (Fin 9) :=
  Finset.univ.filter (fun k => maskBit (profileMask i) k = true)
def profileOK (i j : Fin 57) : Prop := okPair i.val j.val = true
def profileEdge (i j : Fin 57) : Prop := mayEdge i.val j.val = true
instance : DecidableRel profileOK := fun _ _ => inferInstanceAs (Decidable (_=_))
instance : DecidableRel profileEdge := fun _ _ => inferInstanceAs (Decidable (_=_))

theorem profile_at_least_two : ∀ i : Fin 57, 2 ≤ (profileContacts i).card := by decide
theorem profile_at_most_four : ∀ i : Fin 57, (profileContacts i).card ≤ 4 := by decide

variable {V : Type*} [Fintype V] {G : SimpleGraph V}
def Matches (H : Hole G 9) (v : V) (i : Fin 57) : Prop :=
  ∀ k, G.Adj v (H.c k) ↔ k∈profileContacts i

private def modelOfHole (H : Hole G 9) : Model G (@Cyclic 9) := ⟨H.c,H.inj,fun i j => (H.adj i j).symm⟩

private theorem matches_mask {H : Hole G 9} {v : V} {i : Fin 57} (h : Matches H v i) :
    ∀ k, maskBit (profileMask i) k = true ↔ G.Adj v (H.c k) := by
  intro k
  simpa [profileContacts] using (h k).symm

theorem classify_profile (H : Hole G 9) (h4 : FourCycleFree G)
    (h9 : ¬∃ f : Fin 9 → V, InducedPath G f) (x : V) (hx : Outside H.c x)
    (n : ∃ k, G.Adj x (H.c k)) : ∃ i, Matches H x i := by
  classical
  let M := modelOfHole H
  let b := M.contacts x
  let m := encode 9 b
  have mz : m<512 := encode_bound 9 b
  have same : ∀ i, maskBit m i = true ↔ G.Adj x (M.f i) := by
    intro i
    exact (congrArg (· = true) (encode_correct 9 b i)).to_iff.trans (M.contacts_true x i)
  let N : Model G (Single m) := M.extend x hx same
  have ok := List.all_eq_true.mp singleTests m (List.mem_range.mpr mz)
  have Hmem := witnessOK_sound (Single m) (m==0 || masks.contains m) (singleW.getD m 0)
      ok (modelGood9 N h4 h9)
  have non : m ≠ 0 := by
    intro e
    obtain ⟨i,hi⟩ := n
    have it := (same i).mpr hi
    simp [e,maskBit] at it
  have mem : m ∈ masks := by simpa [non] using Hmem
  obtain ⟨p,hp,ep⟩ := List.getElem_of_mem mem
  have len : masks.length = 57 := by decide
  let i : Fin 57 := ⟨p,len ▸ hp⟩
  have e : profileMask i = m := by simpa [profileMask,i,hp] using ep
  refine ⟨i,fun k => ?_⟩
  rw [profileContacts, Finset.mem_filter]
  simpa [e,M,modelOfHole] using (same k).symm

theorem classify_pair (H : Hole G 9) (h4 : FourCycleFree G)
    (h9 : ¬∃ f : Fin 9 → V, InducedPath G f)
    (test : ∀ i j : Fin 57, ∀ e, pairTest i.val j.val e = true)
    {x y : V} (freshX : Outside H.c x) (freshY : Outside H.c y) (xy : x ≠ y)
    {i j : Fin 57} (ij : i≠j) (hx : Matches H x i) (hy : Matches H y j) :
    profileOK i j ∧ (G.Adj x y → profileEdge i j) := by
  classical
  let M := modelOfHole H
  let N : Model G (Single (profileMask i)) := M.extend x freshX (matches_mask hx)
  let e : Bool := decide (G.Adj y x)
  have lastEq : N.f (Fin.last 9) = x := Model.extend_f_new ..
  have fresh : N.Fresh y := by
    intro k
    refine Fin.lastCases ?_ (fun k => ?_) k
    · simpa only [lastEq] using xy.symm
    · simpa [N,M,modelOfHole] using freshY k
  have edges : ∀ k, msecond (profileMask j) e k = true ↔ G.Adj y (N.f k) := by
    intro k
    refine Fin.lastCases ?_ (fun k => ?_) k
    · rw [lastEq]
      have hlt : ¬ (Fin.last 9 : Fin 10).val < 9 := by decide
      simp only [msecond,dif_neg hlt,e,decide_eq_true_eq]
    · simpa [msecond,N,M,modelOfHole] using matches_mask hy k
  let Q : Model G (Double (profileMask i) (profileMask j) e) := N.extend y fresh edges
  have out := fastWitness_sound (profileMask i) (profileMask j) e
    ((i.val==j.val) || (okPair i.val j.val && (!e || mayEdge i.val j.val)))
    (((doubleW e).getD i.val []).getD j.val 0) (test i j e) (modelGood9 Q h4 h9)
  have ne : i.val≠j.val := fun ee => ij (Fin.ext ee)
  have out' : okPair i.val j.val=true ∧ (e=false ∨ mayEdge i.val j.val=true) := by
    simpa [ne] using out
  refine ⟨out'.1,fun h => ?_⟩
  have he : e=true := by simp [e,h.symm]
  simpa [profileEdge,he] using out'.2

end Graffiti133C9


namespace Graffiti133C9
theorem pairChunk0 : (List.range' 0 8).all pairRange = true := by decide
theorem pairChunk1 : (List.range' 8 8).all pairRange = true := by decide
theorem pairChunk2 : (List.range' 16 8).all pairRange = true := by decide
theorem pairChunk3 : (List.range' 24 8).all pairRange = true := by decide
theorem pairChunk4 : (List.range' 32 8).all pairRange = true := by decide
theorem pairChunk5 : (List.range' 40 8).all pairRange = true := by decide
theorem pairChunk6 : (List.range' 48 8).all pairRange = true := by decide
theorem pairChunk7 : (List.range' 56 1).all pairRange = true := by decide

theorem pairTests (i j : Fin 57) (e : Bool) : pairTest i.val j.val e = true := by
  have hr : pairRange i.val = true := by
    by_cases h0 : i.val < 8
    · exact List.all_eq_true.mp pairChunk0 _ (List.mem_range'.mpr ⟨i.val-0,by omega,by simp⟩)
    by_cases h1 : i.val < 16
    · exact List.all_eq_true.mp pairChunk1 _ (List.mem_range'.mpr ⟨i.val-8,by omega,by simp; omega⟩)
    by_cases h2 : i.val < 24
    · exact List.all_eq_true.mp pairChunk2 _ (List.mem_range'.mpr ⟨i.val-16,by omega,by simp; omega⟩)
    by_cases h3 : i.val < 32
    · exact List.all_eq_true.mp pairChunk3 _ (List.mem_range'.mpr ⟨i.val-24,by omega,by simp; omega⟩)
    by_cases h4 : i.val < 40
    · exact List.all_eq_true.mp pairChunk4 _ (List.mem_range'.mpr ⟨i.val-32,by omega,by simp; omega⟩)
    by_cases h5 : i.val < 48
    · exact List.all_eq_true.mp pairChunk5 _ (List.mem_range'.mpr ⟨i.val-40,by omega,by simp; omega⟩)
    by_cases h6 : i.val < 56
    · exact List.all_eq_true.mp pairChunk6 _ (List.mem_range'.mpr ⟨i.val-48,by omega,by simp; omega⟩)
    exact List.all_eq_true.mp pairChunk7 _ (List.mem_range'.mpr ⟨i.val-56,by omega,by simp; omega⟩)
  have ht := List.all_eq_true.mp hr j.val (List.mem_range.mpr j.isLt)
  cases e
  · exact ((Iff.of_eq (Bool.and_eq_true _ _)).mp ht).1
  · exact ((Iff.of_eq (Bool.and_eq_true _ _)).mp ht).2
end Graffiti133C9


namespace Graffiti133C9
open Finset
def weightRows : List (List Nat) := [[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[0],[1],[2],[3],[4],[5],[6],[7],[8],[9],[10],[11],[12],[13],[14],[15],[16],[17],[18],[19],[20],[21],[22],[23],[24],[25],[26],[27],[28],[29],[30,31],[32,33],[34,35],[36,37],[38,39],[40,41],[42,43],[44,45],[46,47]]
def edgeRows : List (List Nat) := [[93,93,93,52,93,93,93,93,93,93,93,93,53,93,93,93,93,93,93,93,93,93,93,93,93,93,51,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,54,93,93,93,93,93,93,93,93,93,93,93,93],[93,93,93,93,93,93,93,93,93,57,59,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,58,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93],[93,93,93,93,93,93,93,93,93,93,63,93,93,64,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,62,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93],[93,93,93,93,93,93,93,93,93,93,93,93,67,93,93,93,93,93,93,93,93,55,93,93,93,93,93,93,93,93,93,93,93,93,93,66,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93],[93,93,93,93,93,93,93,72,93,93,93,93,93,93,93,73,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,71,93,93,93,93,93,93,93,93,93,93,93,93,74,93,93,93,93,93,93,93,93,93],[93,93,93,93,93,93,93,93,93,93,93,93,93,76,78,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,77,93,93,93,93,93,93,93,93,93,93,93],[93,93,93,93,93,93,93,93,93,93,93,93,93,93,81,93,82,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,80,93,93,93,93,93,93,93,93,93,93,93,93,93],[93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,84,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,75,93,93,93,93,93,93,93,93,93,93,83,93,93,93,93,93,93,93,93,93,93,93,93,93,93],[93,93,93,93,93,93,93,93,93,93,93,87,93,93,93,93,93,88,93,93,93,93,93,93,93,93,93,65,93,93,93,93,93,93,93,93,93,93,93,93,93,86,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93],[93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,90,93,93,93,93,93,93,93,93,61,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93],[93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,60,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93],[93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,92,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,89,93,93,93,93,93,93,93,91,93,93,93,93,93,93,93,93,93,93],[93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,50,93,93,56,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93],[93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,49,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93],[93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,79,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93],[93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,48,93,93,93,93,93,93,93,93,93,93,93,70,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93],[93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,69,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93],[93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,68,93,93,93,93,93,93,93,93,85,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93],[93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93],[93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93],[93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93],[93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93],[93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93],[93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93],[93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93],[93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93],[93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93],[93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93],[93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93],[93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93],[93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93],[93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93],[93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93],[93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93],[93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93],[93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93],[93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93],[93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93],[93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93],[93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93],[93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93],[93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93],[93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93],[93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93],[93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93],[93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93],[93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93],[93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93],[93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93],[93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93],[93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93],[93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93],[93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93],[93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93],[93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93],[93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93],[93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93,93]]


def wTokens (i : Fin 57) : Finset Nat := (weightRows.getD i.val []).toFinset
def eToken (ij : Fin 57 × Fin 57) : Nat := ((edgeRows.getD ij.1.val []).getD ij.2.val 93)
def endsOf (t : Nat) : List Nat := TkEnds.getD t []
def supportOK (a b : Nat) : Bool :=
  (endsOf a).all (fun i => (endsOf b).all (fun j => (i==j) || okPair i j))


theorem wTokens_card : ∀ i : Fin 57, (wTokens i).card = (profileContacts i).card - 2 := by decide
theorem wTokens_ends_checked : ∀ i : Fin 57, (weightRows.getD i.val []).all
    (fun t => decide (t<93 ∧ endsOf t = [i.val])) = true := by decide

theorem wTokens_ends (i : Fin 57) (t : Nat) (ht : t∈weightRows.getD i.val []) :
    t<93 ∧ endsOf t = [i.val] := of_decide_eq_true (List.all_eq_true.mp (wTokens_ends_checked i) _ ht)

theorem eToken_ends : ∀ i j : Fin 57, i<j → profileEdge i j →
    eToken (i,j)<93 ∧ endsOf (eToken (i,j)) = [i.val,j.val] := by decide

theorem supportOK_sound : ∀ a b : Fin 93, a≠b → supportOK a.val b.val=true →
    tokenEdge a.val b.val=true := by decide

theorem profileOK_symm : ∀ i j : Fin 57, profileOK i j ↔ profileOK j i := by decide

theorem budget_direct (S : Finset (Fin 57))
    (pair : ∀ i∈S, ∀ j∈S, i<j → profileOK i j) :
    (∑ i∈S, ((profileContacts i).card-2)) +
      ((S ×ˢ S).filter (fun p => p.1<p.2 ∧ profileEdge p.1 p.2)).card ≤ 9 := by
  let F := (S ×ˢ S).filter (fun p => p.1<p.2 ∧ profileEdge p.1 p.2)
  let T := S.biUnion wTokens ∪ F.image eToken
  have w_ends {i : Fin 57} {t : Nat} (h : t∈wTokens i) :=
    wTokens_ends i t (List.mem_toFinset.mp h)
  have e_ends {p : Fin 57 × Fin 57} (h : p∈F) :
      eToken p < 93 ∧ endsOf (eToken p) = [p.1.val,p.2.val] :=
    eToken_ends _ _ (Finset.mem_filter.mp h).2.1 (Finset.mem_filter.mp h).2.2
  have tokenFacts (t : Nat) (ht : t∈T) :
      t<93 ∧ ∀ i∈endsOf t, ∃ j∈S, i=j.val := by
    rcases Finset.mem_union.mp ht with h|h
    · obtain ⟨j,hj,hw⟩ := Finset.mem_biUnion.mp h
      obtain ⟨bd,E⟩ := w_ends hw
      refine ⟨bd,fun i hi => ⟨j,hj,?_⟩⟩
      simpa [E] using hi
    · obtain ⟨p,hp,rfl⟩ := Finset.mem_image.mp h
      obtain ⟨bd,E⟩ := e_ends hp
      obtain ⟨h1,h2⟩ := Finset.mem_product.mp (Finset.mem_filter.mp hp).1
      refine ⟨bd,fun i hi => ?_⟩
      simp only [E,List.mem_cons,List.mem_nil_iff,or_false] at hi
      exact hi.elim (fun eq => ⟨p.1,h1,eq⟩) (fun eq => ⟨p.2,h2,eq⟩)
  have compat (i j : Fin 57) (hi : i∈S) (hj : j∈S) :
      ((i.val == j.val) || okPair i.val j.val) = true := by
    rcases lt_trichotomy i j with h|rfl|h
    · have g : okPair i.val j.val=true := pair i hi j hj h
      simp [g]
    · simp
    · have g : okPair i.val j.val=true := (profileOK_symm _ _).mpr (pair j hj i hi h)
      simp [g]
  have upper := tokenClique_bound T (fun t ht => (tokenFacts t ht).1) (by
    intro a ha b hb ne
    apply supportOK_sound ⟨a,(tokenFacts a ha).1⟩ ⟨b,(tokenFacts b hb).1⟩
      (fun e => ne (congrArg Fin.val e))
    apply List.all_eq_true.mpr
    intro i hi
    apply List.all_eq_true.mpr
    intro j hj
    obtain ⟨p,hp,rfl⟩ := (tokenFacts a ha).2 i hi
    obtain ⟨q,hq,rfl⟩ := (tokenFacts b hb).2 j hj
    exact compat p q hp hq)
  have disjW : (↑S : Set (Fin 57)).PairwiseDisjoint wTokens := by
    intro a ha b hb ne
    apply Finset.disjoint_left.mpr
    intro t hx hy
    have eq := (w_ends hx).2.symm.trans (w_ends hy).2
    apply ne
    apply Fin.ext
    simpa using eq
  have disjAll : Disjoint (S.biUnion wTokens) (F.image eToken) := by
    apply Finset.disjoint_left.mpr
    intro t hx hy
    obtain ⟨i,_,hi⟩ := Finset.mem_biUnion.mp hx
    obtain ⟨p,hp,rfl⟩ := Finset.mem_image.mp hy
    have eq := (w_ends hi).2.symm.trans (e_ends hp).2
    simp at eq
  have eCard : (F.image eToken).card = F.card := by
    apply Finset.card_image_iff.mpr
    intro p hp q hq ee
    have eq := ((e_ends hp).2.symm.trans (congrArg endsOf ee)).trans (e_ends hq).2
    simp only [List.cons.injEq, and_true] at eq
    exact Prod.ext (Fin.ext eq.1) (Fin.ext eq.2)
  have tCard : T.card = (∑ i∈S, ((profileContacts i).card-2)) + F.card := by
    dsimp only [T]
    rw [Finset.card_union_of_disjoint disjAll,Finset.card_biUnion disjW,eCard]
    simp only [wTokens_card]
  rw [tCard] at upper
  exact upper

end Graffiti133C9


namespace Graffiti133C9
open SimpleGraph Graffiti133 Graffiti133NoFive Finset
open scoped BigOperators Classical

variable {V : Type*} [Fintype V] {G : SimpleGraph V}

def HasProfile {P : Type*} (H : Hole G 9) (contacts : P → Finset (Fin 9)) (v : V) (p : P) : Prop :=
  Outside H.c v ∧ ∀ i, G.Adj v (H.c i) ↔ i ∈ contacts p

def markedPairs {P : Type*} [LinearOrder P] (s : Finset P)
    (mayEdge : P → P → Prop) [DecidableRel mayEdge] : Finset (P × P) :=
  (s ×ˢ s).filter fun ab => ab.1 < ab.2 ∧ mayEdge ab.1 ab.2

private theorem inject_profile {P : Type*} (H : Hole G 9) (h4 : FourCycleFree G)
    (contacts : P → Finset (Fin 9)) (two : ∀ p, 2 ≤ (contacts p).card)
    {x y : V} {i : P} (hx : HasProfile H contacts x i) (hy : HasProfile H contacts y i) : x=y := by
  obtain ⟨a,ha,b,hb,ab⟩ := Finset.one_lt_card.mp (show 1 < (contacts i).card from two i)
  exact h4 _ _ _ _ (H.inj.ne ab) ((hx.2 a).mpr ha).symm ((hx.2 b).mpr hb).symm
    ((hy.2 a).mpr ha).symm ((hy.2 b).mpr hb).symm

private noncomputable def row (G : SimpleGraph V) (v : V) (S : Finset V) : ℕ :=
  ∑ w ∈ S, @ite ℕ (G.Adj v w) (Classical.propDecidable _) 1 0

private lemma row_card (v : V) (S : Finset V) :
    row G v S = (S.filter fun w => G.Adj v w).card := by
  classical
  exact (Finset.card_filter _ _).symm

private lemma row_symm (A B : Finset V) :
    (∑ x ∈ A, row G x B) = ∑ y ∈ B, row G y A := by
  classical
  unfold row
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro x _
  apply Finset.sum_congr rfl
  intro y _
  simp only [G.adj_comm y x]

private lemma cycle_row (H : Hole G 9) (i : Fin 9) :
    row G (H.c i) (Finset.univ.image H.c) = 2 := by
  classical
  change (∑ w ∈ Finset.univ.image H.c, (if G.Adj (H.c i) w then 1 else 0 : ℕ))=2
  rw [Finset.sum_image (fun _ _ _ _ eq => H.inj eq)]
  have aux : ∀ i : Fin 9, (Finset.univ.filter fun j => Cyclic i j).card = 2 := by decide
  rw [←aux i,Finset.card_filter]
  apply Finset.sum_congr rfl
  intro j _
  exact if_congr (H.adj i j) rfl rfl

private lemma contact_row {P : Type*} (H : Hole G 9) (contacts : P → Finset (Fin 9))
    {x : V} {i : P} (hx : HasProfile H contacts x i) :
    row G x (Finset.univ.image H.c) = (contacts i).card := by
  classical
  change (∑ w ∈ Finset.univ.image H.c, (if G.Adj x w then 1 else 0 : ℕ))=_
  rw [Finset.sum_image (fun _ _ _ _ eq => H.inj eq)]
  have e : (Finset.univ.filter fun j => j∈contacts i)=contacts i := by ext j; simp
  rw [←e,Finset.card_filter]
  apply Finset.sum_congr rfl
  intro j _
  exact if_congr (hx.2 j) rfl rfl

private noncomputable def lowEdges {P : Type*} [LinearOrder P] (O : Finset V) (q : V → P)
    (G : SimpleGraph V) : Finset (V × V) := by
  classical
  exact (O ×ˢ O).filter (fun p => G.Adj p.1 p.2 ∧ q p.1 < q p.2)

private lemma low_mem {P : Type*} [LinearOrder P] {O : Finset V} {q : V → P} {p : V × V} :
    p∈lowEdges O q G ↔ (p.1∈O ∧ p.2∈O) ∧ G.Adj p.1 p.2 ∧ q p.1 < q p.2 := by
  classical
  simp only [lowEdges,Finset.mem_filter,Finset.mem_product]

private lemma twice_low {P : Type*} [LinearOrder P] (O : Finset V) (q : V → P)
    (inj : Set.InjOn q ↑O) :
    (∑ x ∈ O, row G x O) = 2 * (lowEdges O q G).card := by
  classical
  let L := lowEdges O q G
  let R := (O ×ˢ O).filter fun p => G.Adj p.1 p.2 ∧ q p.2 < q p.1
  let A := (O ×ˢ O).filter fun p => G.Adj p.1 p.2
  have rm (p : V×V) : p∈R ↔ (p.1∈O ∧ p.2∈O) ∧ G.Adj p.1 p.2 ∧ q p.2 < q p.1 := by
    simp only [R,Finset.mem_filter,Finset.mem_product]
  have am (p : V×V) : p∈A ↔ (p.1∈O ∧ p.2∈O) ∧ G.Adj p.1 p.2 := by
    simp only [A,Finset.mem_filter,Finset.mem_product]
  have eq : L ∪ R = A := by
    ext p
    rw [Finset.mem_union,low_mem,rm,am]
    constructor
    · rintro (⟨ho,e,_⟩ | ⟨ho,e,_⟩) <;> exact ⟨ho,e⟩
    · rintro ⟨ho,e⟩
      have ne : q p.1 ≠ q p.2 := fun eq => e.ne (inj ho.1 ho.2 eq)
      rcases lt_or_gt_of_ne ne with a | b
      · exact Or.inl ⟨ho,e,a⟩
      · exact Or.inr ⟨ho,e,b⟩
  have dis : Disjoint L R := Finset.disjoint_left.mpr fun p a b =>
    (not_lt_of_ge (le_of_lt (low_mem.mp a).2.2)) ((rm _).mp b).2.2
  have same : L.card=R.card := by
    refine Finset.card_bij (fun x _ => x.swap) ?_ ?_ ?_
    · intro x hx
      obtain ⟨⟨a,b⟩,e,h⟩ := low_mem.mp hx
      exact (rm _).mpr ⟨⟨b,a⟩,e.symm,h⟩
    · intro a _ b _ e
      exact congrArg Prod.swap e
    · intro x hx
      obtain ⟨⟨a,b⟩,e,h⟩ := (rm _).mp hx
      exact ⟨x.swap,low_mem.mpr ⟨⟨b,a⟩,e.symm,h⟩,rfl⟩
  have cnt : A.card = 2*L.card := by
    rw [←eq,Finset.card_union_of_disjoint dis,←same,Nat.two_mul]
  rw [←cnt]
  unfold row
  rw [←Finset.sum_product O O (fun p : V × V => if G.Adj p.1 p.2 then (1:ℕ) else 0)]
  exact (Finset.card_filter _ _).symm

/- The all-graph reduction to a finite contact-score budget. The input
compatibility and marking theorems are only required on actual profiles. -/
theorem graph_degree_budget (H : Hole G 9) (h4 : FourCycleFree G)
    (contacts : Fin 57 → Finset (Fin 9)) (two : ∀ p, 2 ≤ (contacts p).card)
    (classify : ∀ x, Outside H.c x → ∃ p, HasProfile H contacts x p)
    (okPair mayEdge : Fin 57 → Fin 57 → Prop) [DecidableRel mayEdge]
    (compat : ∀ {x y i j}, x≠y → HasProfile H contacts x i → HasProfile H contacts y j →
      i < j → okPair i j)
    (marked : ∀ {x y i j}, G.Adj x y → HasProfile H contacts x i → HasProfile H contacts y j →
      i < j → mayEdge i j)
    (budget : ∀ S : Finset (Fin 57), (∀ i ∈ S, ∀ j ∈ S, i < j → okPair i j) →
      (∑ i ∈ S, ((contacts i).card-2)) + (markedPairs S mayEdge).card ≤ 9) :
    (∑ v : V, row G v Finset.univ) ≤ 4 * Fintype.card V := by
  classical
  let C : Finset V := Finset.univ.image H.c
  let O : Finset V := Finset.univ \ C
  have old : C.card=9 := by rw [Finset.card_image_of_injective _ H.inj]; simp
  have size : O.card+9=Fintype.card V := by
    have h := Finset.card_sdiff_add_card_eq_card (Finset.subset_univ C)
    rw [old,Finset.card_univ] at h
    exact h
  have out (v : V) (hv : v∈O) : Outside H.c v := by
    intro i e
    exact (Finset.mem_sdiff.mp hv).2 (Finset.mem_image.mpr ⟨i,Finset.mem_univ _,e.symm⟩)
  let q (v : V) := if hv : v∈O then Classical.choose (classify v (out v hv)) else 0
  have prof (v : V) (hv : v∈O) : HasProfile H contacts v (q v) := by
    rw [show q v=Classical.choose (classify v (out v hv)) from dif_pos hv]
    exact Classical.choose_spec (classify v (out v hv))
  have qi : Set.InjOn q ↑O := by
    intro u hu v hv eq
    exact inject_profile H h4 contacts two (prof u hu) (eq.symm ▸ prof v hv)
  let S := O.image q
  have hclique (i : Fin 57) (hi : i∈S) (j : Fin 57) (hj : j∈S) (ij : i < j) : okPair i j := by
    obtain ⟨x,hx,rfl⟩ := Finset.mem_image.mp hi
    obtain ⟨y,hy,rfl⟩ := Finset.mem_image.mp hj
    exact compat (fun e => (ne_of_lt ij) (congrArg q e)) (prof x hx) (prof y hy) ij
  have markedBound : (lowEdges O q G).card ≤ (markedPairs S mayEdge).card := by
    refine Finset.card_le_card_of_injOn (fun p => (q p.1,q p.2)) ?_ ?_
    · intro p hp
      obtain ⟨⟨a,b⟩,e,lt⟩ := low_mem.mp hp
      exact Finset.mem_filter.mpr ⟨Finset.mem_product.mpr ⟨Finset.mem_image_of_mem _ a,
        Finset.mem_image_of_mem _ b⟩,lt,marked e (prof _ a) (prof _ b) lt⟩
    · intro a ha b hb e
      have ha := (low_mem.mp ha).1
      have hb := (low_mem.mp hb).1
      exact Prod.ext (qi ha.1 hb.1 (congrArg Prod.fst e)) (qi ha.2 hb.2 (congrArg Prod.snd e))
  have score : (∑ v ∈ O, ((contacts (q v)).card-2)) + (lowEdges O q G).card ≤ 9 := by
    have b := budget S hclique
    rw [show (∑ i ∈ S, ((contacts i).card-2)) =
      ∑ v ∈ O, ((contacts (q v)).card-2) from Finset.sum_image (fun _ a _ b e => qi a b e)] at b
    omega
  have cSum : (∑ v ∈ C, row G v C)=18 := by
    change (∑ v ∈ Finset.univ.image H.c, row G v C)=18
    rw [Finset.sum_image (fun _ _ _ _ e => H.inj e)]
    have cRow (i : Fin 9) : row G (H.c i) C=2 := cycle_row H i
    simp_rw [cRow]
    simp
  have weight : (∑ v ∈ O,row G v C) =
      (∑ v ∈ O,((contacts (q v)).card-2)) + 2*O.card := by
    have eq (v : V) (hv : v∈O) : row G v C= ((contacts (q v)).card-2)+2 := by
      rw [contact_row H contacts (prof v hv)]
      have := two (q v)
      omega
    rw [Finset.sum_congr rfl eq,Finset.sum_add_distrib]
    simp [Nat.mul_comm]
  have split (f : V → ℕ) : (∑ v : V, f v) = (∑ v ∈ C,f v)+(∑ v ∈ O,f v) := by
    simpa [O,Nat.add_comm] using (Finset.sum_sdiff (f:=f) (Finset.subset_univ C)).symm
  have rows (v : V) : row G v Finset.univ = row G v C + row G v O :=
    split (fun w => @ite ℕ (G.Adj v w) (Classical.propDecidable _) 1 0)
  rw [split (fun v => row G v Finset.univ)]
  simp_rw [rows,Finset.sum_add_distrib]
  rw [cSum,row_symm (G:=G) C O,weight,twice_low O q qi]
  omega

end Graffiti133C9


namespace Graffiti133C9
open SimpleGraph Graffiti133 Graffiti133NoFive Finset

theorem dominating_nine_edge_bound {V : Type*} [Fintype V] {G : SimpleGraph V}
    (H : Hole G 9) (h4 : FourCycleFree G) (h9 : ¬ ∃ f : Fin 9 → V, InducedPath G f)
    (dom : ∀ x, Outside H.c x → ∃ i, G.Adj x (H.c i)) :
    2 * Nat.card G.edgeSet ≤ 4 * Fintype.card V := by
  classical
  have h := graph_degree_budget H h4 profileContacts profile_at_least_two
    (fun x hx => by
      obtain ⟨i,hi⟩ := classify_profile H h4 h9 x hx (dom x hx)
      exact ⟨i,hx,hi⟩)
    profileOK profileEdge
    (fun ne hx hy ij => (classify_pair H h4 h9 pairTests hx.1 hy.1 ne ij.ne hx.2 hy.2).1)
    (fun e hx hy ij => (classify_pair H h4 h9 pairTests hx.1 hy.1 e.ne ij.ne hx.2 hy.2).2 e)
    budget_direct
  have eq (v : V) : row G v univ = G.degree v := by
    rw [row_card, ← G.card_neighborFinset_eq_degree v]
    congr 1
    ext i
    simp
  simp only [eq] at h
  rw [G.sum_degrees_eq_twice_card_edges, G.edgeFinset_card] at h
  rw [Nat.card_eq_fintype_card]
  exact h

end Graffiti133C9

theorem OMA.solution : OMA.R_WrittenOnTheWallII_GraphConjecture133_conjecture133_R1_H1_R1_H2_R1_H3_R1.H1 := by
  classical
  intro α _ _ _ G _ h4 _ _ gap _ hdegree h
  obtain ⟨hp,c,inj,adj,dom⟩ := h
  let H : Graffiti133NoFive.Hole G 9 := ⟨c,inj,adj⟩
  have h9 : ¬ ∃ f : Fin 9 → α, Graffiti133.InducedPath G f := by
    rintro ⟨f,hf⟩
    have hl := SimpleGraph.length_le_path_of_isInducedPath G (List.ofFn f)
      (Graffiti133.inducedList_ofFn G f hf)
    simp at hl
    omega
  have hE := Graffiti133C9.dominating_nine_edge_bound H ((Graffiti133.fourCycleFree_iff G).mpr h4) h9 dom
  have hd := Nat.mul_le_mul_right (Fintype.card α)
    (show 4 ≤ G.path - G.radius.toNat by omega)
  omega


end
end
