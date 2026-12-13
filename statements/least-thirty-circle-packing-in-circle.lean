import Mathlib

/-!
# Smallest circle containing 30 unit circles

Source: https://www.packomania.com/cci/cci.html (circle packing in a circle), as stated on
https://lefttosolve.com/p/least-thirty-circle-packing-in-circle (proposed by @BrandonHilde).

Let `R₃₀` be the least real number `R` such that `30` closed unit disks with pairwise disjoint
interiors can be placed inside a closed disk of radius `R`.  Equivalently, `R₃₀ - 1` is the least
`b` for which there are points `p₁, …, p₃₀` of the plane with `‖pᵢ‖ ≤ b` for all `i` and
`‖pᵢ - pⱼ‖ ≥ 2` for `i ≠ j`; by compactness that least value is attained.

The conjecture of the source is

  `R₃₀ = 1 + √x₀ = 6.19774107087922602…`,

where `x₀ = 27.0165122399…` is the largest real root of the polynomial `P` of degree `44` whose
integer coefficients `c₀, …, c₄₄` are listed below.  The polynomial and an exact-arithmetic
certificate of the upper bound `R₃₀ ≤ 1 + √x₀` come from the proposer's repository, referenced on
the page; the open part is the lower bound, that no `30` unit disks fit in a smaller disk.  A
solution may prove the conjecture or determine a different value of `R₃₀`.

Modelling choices:
* Points are `EuclideanSpace ℝ (Fin 2)`, so `‖p‖` is the distance to the origin and `‖p - q‖` the
  distance between two points.  `30` closed unit disks with pairwise disjoint interiors lie in a
  closed disk of radius `R` exactly when their centres are pairwise at distance at least `2` and at
  distance at most `R - 1` from the centre of that disk; translating the centre to the origin gives
  the formulation used here.
* `x₀` is the supremum of the real roots of `P`, i.e. the largest real root: `P` has degree `44`,
  so its root set is finite and the supremum is attained.  (The supremum of the empty set is `0`,
  which is why `P` is given with its top coefficient `16`.)
* `main` states the conjecture itself, not the known upper bound alone.
-/

namespace OMA.S_least_thirty_circle_packing_in_circle

/-- The integer coefficients `c₀, …, c₄₄` of the polynomial `P` of the conjecture, in this order. -/
def coeffs : List ℤ :=
  [  -604462909807314587353088, 12844836833405434981253120, -131659577542405708557844480, 866979262590038164782448640,
  -4121461876207172904011431936, 15068859530641119101574971392, -44082198627617116695367254016, 105983012261060825118683430912,
  -213459481933563655543314186240, 365305074643765578524434366464, -536927627390022657288167227392, 683384208996315943924905541632,
  -757955245456519483020969771008, 736095423120314546692768661504, -628166280476433121861263425536, 472205627591654166583228497920,
  -313139999001516395147244339200, 183278697986298991002133725184, -94629576961396105841173594112, 43028471874482908124034367488,
  -17176630799712830347387338752, 5988567674495269752778260480, -1808255025121505118018076672, 466206727273977043665027072,
  -99949856453075149785137152, 16793072052436538159529984, -1820945365928925850501120, -32104808925942652076032,
  75525787858870126772224, -22487476127326875418624, 4499048365910265954304, -699861117509700681728,
  88363851778658729984, -9187767366025056256, 788408723962447872, -55522354485972224,
  3168659912855808, -143429632380720, 4967355304152, -123215536572,
  1879404313, -8463828, -214276, 2256,
  16]

/-- `P(x) = ∑_{k=0}^{44} c_k x^k`: the polynomial whose largest real root is `x₀`. -/
noncomputable def P : Polynomial ℝ :=
  (Finset.range 45).sum fun k => Polynomial.C ((coeffs.getD k 0 : ℝ)) * Polynomial.X ^ k

/-- `x₀ = 27.0165122399…`: the largest real root of `P`. -/
noncomputable def x0 : ℝ := sSup {x : ℝ | P.eval x = 0}

/-- `bestB n`: the least `b ≥ 0` such that `n` points of the plane, pairwise at distance at least
`2`, all lie in the closed disk of radius `b` about the origin. -/
noncomputable def bestB (n : ℕ) : ℝ :=
  sInf {b : ℝ | 0 ≤ b ∧ ∃ p : Fin n → EuclideanSpace ℝ (Fin 2),
    (∀ i, ‖p i‖ ≤ b) ∧ (∀ i j : Fin n, i ≠ j → 2 ≤ ‖p i - p j‖)}

/-- `R₃₀`: the least radius of a closed disk containing `30` closed unit disks with pairwise
disjoint interiors, i.e. `1 + bestB 30`. -/
noncomputable def R30 : ℝ := 1 + bestB 30

/-- The conjecture: `R₃₀ = 1 + √x₀ = 6.19774107087922602…`. -/
theorem main : R30 = 1 + Real.sqrt x0 := by
  sorry

end OMA.S_least_thirty_circle_packing_in_circle
