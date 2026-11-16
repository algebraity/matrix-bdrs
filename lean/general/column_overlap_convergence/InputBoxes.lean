import GlobalConvergence
import Mathlib.Analysis.Convex.Basic

namespace BDRS.ColumnOverlap
open BDRS.Cycle BDRS.PosteriorOverlap BDRS.MarginalOverlap
open Set
open scoped BigOperators
noncomputable section
variable {I J : Type*} [Fintype I] [Fintype J] [Nonempty I] [Nonempty J]

def pairBox (j0 : J) (lo hi : J → J → ℝ) : Set (J → ℝ) :=
  {x | x j0 = 0 ∧ ∀ j h, lo j h ≤ x j-x h ∧ x j-x h ≤ hi j h}
def imageLo (c : J → ℝ) (upper : J → J → ℝ) (j h : J) : ℝ :=
  Real.log (c j/c h)-Real.log (upper j h)
def imageHi (c : J → ℝ) (lower : J → J → ℝ) (j h : J) : ℝ :=
  Real.log (c j/c h)-Real.log (lower j h)
def inputBox (j0 : J) (lo hi : J → J → ℝ) : Set (J → ℝ) :=
  pairBox j0 (fun j h => 2*lo j h-hi j h) (fun j h => 2*hi j h-lo j h)

lemma pairBox_closed (j0 : J) (lo hi : J → J → ℝ) : IsClosed (pairBox j0 lo hi) := by
  have hg : IsClosed {x : J → ℝ | x j0 = 0} := isClosed_eq (continuous_apply j0) continuous_const
  have hp : ∀ j h, IsClosed {x : J → ℝ | lo j h ≤ x j-x h ∧ x j-x h ≤ hi j h} := by
    intro j h
    exact (isClosed_le continuous_const ((continuous_apply j).sub (continuous_apply h))).inter
      (isClosed_le ((continuous_apply j).sub (continuous_apply h)) continuous_const)
  convert hg.inter (isClosed_iInter (fun j => isClosed_iInter (fun h => hp j h))) using 1
  ext x
  simp [pairBox]

lemma pairBox_convex (j0 : J) (lo hi : J → J → ℝ) : Convex ℝ (pairBox j0 lo hi) := by
  intro x hx y hy a b ha hb hab
  constructor
  · simp [Pi.add_apply,Pi.smul_apply,smul_eq_mul,hx.1,hy.1]
  · intro j h
    have hxj := hx.2 j h
    have hyj := hy.2 j h
    have hlo1 := mul_le_mul_of_nonneg_left hxj.1 ha
    have hlo2 := mul_le_mul_of_nonneg_left hyj.1 hb
    have hhi1 := mul_le_mul_of_nonneg_left hxj.2 ha
    have hhi2 := mul_le_mul_of_nonneg_left hyj.2 hb
    have hlid := congrArg (fun v : ℝ => v*lo j h) hab
    have huid := congrArg (fun v : ℝ => v*hi j h) hab
    change lo j h ≤ a*x j+b*y j-(a*x h+b*y h) ∧
      a*x j+b*y j-(a*x h+b*y h) ≤ hi j h
    constructor <;> nlinarith

lemma pairBox_subset_inputBox (j0 : J) {lo hi : J → J → ℝ} (horder : ∀ j h, lo j h ≤ hi j h) :
    pairBox j0 lo hi ⊆ inputBox j0 lo hi := by
  intro x hx
  refine ⟨hx.1,?_⟩
  intro j h
  have h1 := hx.2 j h
  have h2 := horder j h
  constructor <;> dsimp [inputBox,pairBox] at * <;> linarith

lemma extrap_pairBox_mem_inputBox (j0 : J) {lo hi : J → J → ℝ}
    {x y : J → ℝ} (hx : x ∈ pairBox j0 lo hi) (hy : y ∈ pairBox j0 lo hi) :
    (fun j => 2*x j-y j) ∈ inputBox j0 lo hi := by
  constructor
  · change 2*x j0-y j0 = 0
    rw [hx.1,hy.1]
    ring
  · intro j h
    have h1 := hx.2 j h
    have h2 := hy.2 j h
    constructor <;> dsimp [inputBox,pairBox] at * <;> linarith

lemma denominator_column_bounds {K : I → J → ℝ} {r : I → ℝ} {z : J → ℝ}
    {lower upper : J → J → ℝ}
    (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i) (hz : ∀ j, 0 < z j)
    (hlo : ∀ i j h, lower j h*K i h ≤ K i j)
    (hhi : ∀ i j h, K i j ≤ upper j h*K i h) (j h : J) :
    lower j h*colDen K r z h ≤ colDen K r z j ∧
      colDen K r z j ≤ upper j h*colDen K r z h := by
  have hp : ∀ i, 0 ≤ r i/rowDen K z i := fun i => (div_pos (hr i) (rowDen_pos hK hz i)).le
  constructor
  · unfold colDen
    rw [Finset.mul_sum]
    exact Finset.sum_le_sum (fun i _ => by
      have hh := mul_le_mul_of_nonneg_right (hlo i j h) (hp i)
      nlinarith)
  · unfold colDen
    rw [Finset.mul_sum]
    exact Finset.sum_le_sum (fun i _ => by
      have hh := mul_le_mul_of_nonneg_right (hhi i j h) (hp i)
      nlinarith)

lemma logMap_image_bounds {K : I → J → ℝ} {r : I → ℝ} {c x : J → ℝ}
    {lower upper : J → J → ℝ}
    (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i) (hc : ∀ j, 0 < c j)
    (hlopos : ∀ j h, 0 < lower j h) (hhipos : ∀ j h, 0 < upper j h)
    (hlo : ∀ i j h, lower j h*K i h ≤ K i j)
    (hhi : ∀ i j h, K i j ≤ upper j h*K i h) (j h : J) :
    imageLo c upper j h ≤ logMap K r c x j-logMap K r c x h ∧
      logMap K r c x j-logMap K r c x h ≤ imageHi c lower j h := by
  have hz : ∀ j, 0 < Real.exp (x j) := fun j => Real.exp_pos _
  have hDj := colDen_pos hK hr hz j
  have hDh := colDen_pos hK hr hz h
  have hbounds := denominator_column_bounds hK hr hz hlo hhi j h
  have hloglo := Real.log_le_log (mul_pos (hlopos j h) hDh) hbounds.1
  have hloghi := Real.log_le_log hDj hbounds.2
  rw [Real.log_mul (ne_of_gt (hlopos j h)) (ne_of_gt hDh)] at hloglo
  rw [Real.log_mul (ne_of_gt (hhipos j h)) (ne_of_gt hDh)] at hloghi
  unfold imageLo imageHi logMap
  rw [Real.log_div (ne_of_gt (hc j)) (ne_of_gt (hc h))]
  constructor <;> linarith

lemma normalizedLogMap_image_mem {K : I → J → ℝ} {r : I → ℝ} {c x : J → ℝ}
    {lower upper : J → J → ℝ} (j0 : J)
    (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i) (hc : ∀ j, 0 < c j)
    (hlopos : ∀ j h, 0 < lower j h) (hhipos : ∀ j h, 0 < upper j h)
    (hlo : ∀ i j h, lower j h*K i h ≤ K i j)
    (hhi : ∀ i j h, K i j ≤ upper j h*K i h) :
    normalizedLogMap K r c j0 x ∈ pairBox j0 (imageLo c upper) (imageHi c lower) := by
  constructor
  · simp [normalizedLogMap]
  · intro j h
    have hb := logMap_image_bounds (x := x) hK hr hc hlopos hhipos hlo hhi j h
    dsimp [normalizedLogMap]
    constructor <;> linarith

#print axioms normalizedLogMap_image_mem
end
end BDRS.ColumnOverlap
