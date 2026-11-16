import PowerRatioDerivative
import OutputScalarGap

namespace BDRS.ConditionalMoments
open BDRS.TwoRow BDRS.TwoRow.OutputGap
open scoped BigOperators
noncomputable section
set_option maxHeartbeats 0
variable {J : Type*} [Fintype J] [Nonempty J]

def physicalWeight (k c : J → ℝ) (x y : ℝ) (j : J) : ℝ :=
  c j/((1+k j*x)^2*(1+k j*y))
def physicalMoment (k c : J → ℝ) (x y : ℝ) : ℕ → ℝ :=
  moment (physicalWeight k c x y) k
def physicalRatio (k c : J → ℝ) (x y : ℝ) : ℝ :=
  minor (physicalMoment k c x y) 1/minor (physicalMoment k c x y) 0
def ordinaryRatio (k c : J → ℝ) (x : ℝ) : ℝ :=
  ordinary k (fun j => c j*k j) x/ordinary k c x
def reducedSign (k c : J → ℝ) (x y : ℝ) : ℝ :=
  (ordinaryRatio k c x)^2-physicalRatio k c x y

lemma physicalWeight_pos {k c : J → ℝ} (hk : ∀ j,0<k j) (hc : ∀ j,0<c j)
    {x y : ℝ} (hx : 0<x) (hy : 0<y) (j : J) : 0<physicalWeight k c x y j := by
  unfold physicalWeight
  have hkj := hk j
  have hcj := hc j
  positivity

lemma physicalMoment_power_lag (k c : J → ℝ) (x y : ℝ) :
    physicalMoment k c x y=powerMoment k (fun j => c j/(1+k j*x)^2) 1 y := by
  funext n
  unfold physicalMoment powerMoment moment
  apply Finset.sum_congr rfl
  intro j _
  simp only [physicalWeight,powerWeight,pow_one,div_mul_eq_div_div]

lemma physicalMoment_power_current (k c : J → ℝ) (x y : ℝ) :
    physicalMoment k c x y=powerMoment k (fun j => c j/(1+k j*y)) 2 x := by
  funext n
  unfold physicalMoment powerMoment moment
  apply Finset.sum_congr rfl
  intro j _
  change c j/((1+k j*x)^2*(1+k j*y))*(k j)^n=
    (c j/(1+k j*y))/(1+k j*x)^2*(k j)^n
  rw [mul_comm ((1+k j*x)^2) (1+k j*y),div_mul_eq_div_div]

lemma physicalMoment_shift (k c : J → ℝ) (x y : ℝ) :
    physicalMoment k (fun j => c j*k j) x y=
      (fun n => physicalMoment k c x y (n+1)) := by
  funext n
  unfold physicalMoment moment physicalWeight
  apply Finset.sum_congr rfl
  intro j _
  rw [pow_succ]
  ring

lemma moment_linear_product (w k : J → ℝ) (u v : ℝ) :
    (∑ j,w j*(1+k j*u)*(1+k j*v))=
      moment w k 0+(u+v)*moment w k 1+u*v*moment w k 2 := by
  unfold moment
  rw [Finset.mul_sum,Finset.mul_sum,←Finset.sum_add_distrib,←Finset.sum_add_distrib]
  apply Finset.sum_congr rfl
  intro j _
  ring

lemma physical_sum_identities {k c : J → ℝ} (hk : ∀ j,0<k j)
    {x y : ℝ} (hx : 0<x) (hy : 0<y) :
    ordinary k c y=physicalMoment k c x y 0+2*x*physicalMoment k c x y 1+
        x^2*physicalMoment k c x y 2 ∧
    extrapolated k c x y=physicalMoment k c x y 0+2*y*physicalMoment k c x y 1+
        y^2*physicalMoment k c x y 2 ∧
    ordinary k c x=physicalMoment k c x y 0+(x+y)*physicalMoment k c x y 1+
        x*y*physicalMoment k c x y 2 := by
  have hdx : ∀ j,1+k j*x≠0 := fun j => ne_of_gt (by nlinarith [mul_pos (hk j) hx])
  have hdy : ∀ j,1+k j*y≠0 := fun j => ne_of_gt (by nlinarith [mul_pos (hk j) hy])
  have ho : ordinary k c y=
      ∑ j,physicalWeight k c x y j*(1+k j*x)*(1+k j*x) := by
    apply Finset.sum_congr rfl
    intro j _
    unfold physicalWeight
    field_simp [hdx j,hdy j]
    <;> ring
  have he : extrapolated k c x y=
      ∑ j,physicalWeight k c x y j*(1+k j*y)*(1+k j*y) := by
    apply Finset.sum_congr rfl
    intro j _
    unfold physicalWeight
    field_simp [hdx j,hdy j]
    <;> ring
  have hw : ordinary k c x=
      ∑ j,physicalWeight k c x y j*(1+k j*x)*(1+k j*y) := by
    apply Finset.sum_congr rfl
    intro j _
    unfold physicalWeight
    field_simp [hdx j,hdy j]
    <;> ring
  constructor
  · rw [ho,moment_linear_product]
    unfold physicalMoment
    ring
  · constructor
    · rw [he,moment_linear_product]
      unfold physicalMoment
      ring
    · rw [hw,moment_linear_product]
      rfl

/-- The reciprocal product is the actual unshifted physical product. -/
theorem physical_kappa_minus_one {k c : J → ℝ} (hk : ∀ j,0<k j) (hc : ∀ j,0<c j)
    {x y : ℝ} (hx : 0<x) (hy : 0<y) :
    momentRatio k c x y-1=(x-y)^2*minor (physicalMoment k c x y) 0/(ordinary k c x)^2 := by
  obtain ⟨ho,he,hw⟩ := physical_sum_identities (c:=c) hk hx hy
  have hprod : extrapolated k c x y*ordinary k c y-(ordinary k c x)^2=
      (x-y)^2*minor (physicalMoment k c x y) 0 := by
    rw [ho,he,hw]
    unfold minor
    ring
  have hW := ordinary_pos hk hc hx
  unfold momentRatio
  field_simp [ne_of_gt hW]
  nlinarith [hprod]

theorem physical_minor_pos {k c : J → ℝ} (hk : ∀ j,0<k j) (hc : ∀ j,0<c j)
    {x y : ℝ} (hx : 0<x) (hy : 0<y) (hrich : ∃ i j,k i≠k j) :
    0<minor (physicalMoment k c x y) 0 := by
  classical
  exact minor_pos (physicalWeight_pos hk hc hx hy) hrich

/-- Both products use the SAME physical kernel, current, lag and masses. -/
theorem physical_kappa_factorization {k c : J → ℝ} (hk : ∀ j,0<k j) (hc : ∀ j,0<c j)
    {x y : ℝ} (hx : 0<x) (hy : 0<y) (hrich : ∃ i j,k i≠k j) :
    momentRatio k c x y-momentRatio k (fun j => c j*k j) x y=
      (x-y)^2*minor (physicalMoment k c x y) 0/(ordinary k (fun j => c j*k j) x)^2*
        reducedSign k c x y := by
  have hck : ∀ j,0<c j*k j := fun j => mul_pos (hc j) (hk j)
  have h1 := physical_kappa_minus_one hk hc hx hy
  have h0 := physical_kappa_minus_one hk hck hx hy
  have hshift : minor (physicalMoment k (fun j => c j*k j) x y) 0=
      minor (physicalMoment k c x y) 1 := by
    rw [physicalMoment_shift]
    rfl
  rw [hshift] at h0
  have hd := physical_minor_pos hk hc hx hy hrich
  have hW1 := ordinary_pos hk hc hx
  have hW0 := ordinary_pos hk hck hx
  have he : momentRatio k c x y-momentRatio k (fun j => c j*k j) x y=
      (x-y)^2*minor (physicalMoment k c x y) 0/(ordinary k c x)^2-
      (x-y)^2*minor (physicalMoment k c x y) 1/(ordinary k (fun j => c j*k j) x)^2 := by
    linarith
  rw [he]
  unfold reducedSign physicalRatio ordinaryRatio
  field_simp [ne_of_gt hd,ne_of_gt hW1,ne_of_gt hW0]
  <;> ring

theorem reducedSign_strict_lag {k c : J → ℝ} (hk : ∀ j,0<k j) (hc : ∀ j,0<c j)
    {x u v : ℝ} (hx : 0<x) (hu : 0<u) (huv : u<v)
    (hrich : ∃ i j l,k i≠k j ∧ k i≠k l ∧ k j≠k l) :
    reducedSign k c x u<reducedSign k c x v := by
  let a : J → ℝ := fun j => c j/(1+k j*x)^2
  have ha : ∀ j,0<a j := fun j => div_pos (hc j)
    (sq_pos_of_pos (by nlinarith [mul_pos (hk j) hx]))
  have hh := powerRatio_strict_antitone hk ha (show 1≤(1:ℕ) by norm_num) hrich hu huv
  unfold reducedSign physicalRatio
  rw [physicalMoment_power_lag,physicalMoment_power_lag]
  change (ordinaryRatio k c x)^2-powerRatio k a 1 u<
    (ordinaryRatio k c x)^2-powerRatio k a 1 v
  linarith

#print axioms physical_kappa_minus_one
#print axioms physical_kappa_factorization
#print axioms reducedSign_strict_lag
end
end BDRS.ConditionalMoments
