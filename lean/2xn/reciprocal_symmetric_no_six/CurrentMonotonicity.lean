import TwoRowProperties
import Mathlib.Analysis.Calculus.MeanValue

namespace BDRS.TwoRow.Reciprocal
open BDRS.TwoRow
open scoped BigOperators
noncomputable section
set_option maxHeartbeats 0
variable {J : Type*} [Fintype J] [Nonempty J]

def currentWeight (k c : J → ℝ) (y x : ℝ) (j : J) : ℝ :=
  c j*(1+k j*y)/(1+k j*x)^3
def currentMoment (k c : J → ℝ) (y x : ℝ) (n : ℕ) : ℝ :=
  ∑ j,currentWeight k c y x j*(k j)^n

lemma currentWeight_pos {k c : J → ℝ} {x y : ℝ}
    (hk : ∀ j,0<k j) (hc : ∀ j,0<c j) (hx : 0<x) (hy : 0<y) (j : J) :
    0<currentWeight k c y x j := by
  unfold currentWeight
  have hkj := hk j
  have hcj := hc j
  positivity

lemma current_moment_relations {k c : J → ℝ} {x y : ℝ}
    (hk : ∀ j,0<k j) (hx : 0<x) :
    numerator k c x y=currentMoment k c y x 0+x*currentMoment k c y x 1 ∧
      denominator k c x y=currentMoment k c y x 1+x*currentMoment k c y x 2 := by
  constructor
  · unfold numerator currentMoment
    rw [Finset.mul_sum,← Finset.sum_add_distrib]
    apply Finset.sum_congr rfl
    intro j hj
    have hd : 0<1+k j*x := by nlinarith [mul_pos (hk j) hx]
    unfold currentWeight
    field_simp [ne_of_gt hd]
    <;> ring
  · unfold denominator currentMoment
    rw [Finset.mul_sum,← Finset.sum_add_distrib]
    apply Finset.sum_congr rfl
    intro j hj
    have hd : 0<1+k j*x := by nlinarith [mul_pos (hk j) hx]
    unfold currentWeight
    field_simp [ne_of_gt hd]
    <;> ring

lemma current_moment_variance {k c : J → ℝ} {x y : ℝ}
    (hk : ∀ j,0<k j) (hc : ∀ j,0<c j) (hx : 0<x) (hy : 0<y) :
    0≤currentMoment k c y x 0*currentMoment k c y x 2-(currentMoment k c y x 1)^2 := by
  have hh := BDRS.TwoColumn.variance_nonneg (r:=currentWeight k c y x) (a:=k)
    (currentWeight_pos hk hc hx hy)
  simpa only [currentMoment,pow_zero,mul_one,pow_one,BDRS.TwoColumn.mass] using hh

lemma squared_ratio_derivative {a k x : ℝ} (hd : 1+k*x≠0) :
    HasDerivAt (fun z => a/(1+k*z)^2) (-2*a*k/(1+k*x)^3) x := by
  have hh := (hasDerivAt_const x a).div
    ((((hasDerivAt_id x).const_mul k).const_add 1).pow 2) (pow_ne_zero 2 hd)
  convert hh using 1
  · rfl
  · simp only [Pi.pow_apply,id_eq] 
    field_simp [hd]
    <;> ring

lemma numerator_current_derivative {k c : J → ℝ} {x y : ℝ}
    (hk : ∀ j,0<k j) (hx : 0<x) :
    HasDerivAt (fun z => numerator k c z y) (-2*currentMoment k c y x 1) x := by
  have hd : ∀ j ∈ (Finset.univ : Finset J),
      HasDerivAt (fun z => c j*(1+k j*y)/(1+k j*z)^2)
        (-2*currentWeight k c y x j*k j) x := by
    intro j hj
    have hh := squared_ratio_derivative (a:=c j*(1+k j*y))
      (ne_of_gt (by nlinarith [mul_pos (hk j) hx] : 0<1+k j*x))
    convert hh using 1
    dsimp [currentWeight]
    ring
  convert HasDerivAt.fun_sum hd using 1
  · rfl
  · unfold currentMoment
    rw [Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro j hj
    simp only [pow_one]
    ring

lemma denominator_current_derivative {k c : J → ℝ} {x y : ℝ}
    (hk : ∀ j,0<k j) (hx : 0<x) :
    HasDerivAt (fun z => denominator k c z y) (-2*currentMoment k c y x 2) x := by
  have hd : ∀ j ∈ (Finset.univ : Finset J),
      HasDerivAt (fun z => c j*k j*(1+k j*y)/(1+k j*z)^2)
        (-2*currentWeight k c y x j*(k j)^2) x := by
    intro j hj
    have hh := squared_ratio_derivative (a:=c j*k j*(1+k j*y))
      (ne_of_gt (by nlinarith [mul_pos (hk j) hx] : 0<1+k j*x))
    convert hh using 1
    dsimp [currentWeight]
    ring
  convert HasDerivAt.fun_sum hd using 1
  · rfl
  · unfold currentMoment
    rw [Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro j hj
    ring

def currentSlope (k c : J → ℝ) (rho y x : ℝ) : ℝ :=
  2*rho*(currentMoment k c y x 0*currentMoment k c y x 2-
    (currentMoment k c y x 1)^2)/(denominator k c x y)^2

theorem scalarMap_current_derivative {k c : J → ℝ} {rho x y : ℝ}
    (hk : ∀ j,0<k j) (hc : ∀ j,0<c j) (hx : 0<x) (hy : 0<y) :
    HasDerivAt (fun z => scalarMap k c rho z y) (currentSlope k c rho y x) x := by
  have hN := numerator_current_derivative (c:=c) (y:=y) hk hx
  have hD := denominator_current_derivative (c:=c) (y:=y) hk hx
  have hh := (hN.const_mul rho).div hD (ne_of_gt (denominator_pos hk hc hx hy))
  convert hh using 1
  · rfl
  · obtain ⟨h1,h2⟩ := current_moment_relations (c:=c) (y:=y) hk hx
    unfold currentSlope
    rw [h1,h2]
    ring

lemma currentSlope_nonneg {k c : J → ℝ} {rho x y : ℝ}
    (hk : ∀ j,0<k j) (hc : ∀ j,0<c j) (hrho : 0<rho) (hx : 0<x) (hy : 0<y) :
    0≤currentSlope k c rho y x := by
  unfold currentSlope
  exact div_nonneg (mul_nonneg (by positivity) (current_moment_variance hk hc hx hy))
    (sq_nonneg _)

/-- The same physical scalar map is weakly increasing in its positive current. -/
theorem scalarMap_current_monotone {k c : J → ℝ} {rho y u v : ℝ}
    (hk : ∀ j,0<k j) (hc : ∀ j,0<c j) (hrho : 0<rho)
    (hy : 0<y) (hu : 0<u) (huv : u≤v) : scalarMap k c rho u y≤scalarMap k c rho v y := by
  have hv : 0<v := hu.trans_le huv
  have hder : ∀ t,HasDerivAt (fun s => scalarMap k c rho (Real.exp s) y)
      (currentSlope k c rho y (Real.exp t)*Real.exp t) t := by
    intro t
    exact (scalarMap_current_derivative hk hc (Real.exp_pos t) hy).comp t (Real.hasDerivAt_exp t)
  have hnn : ∀ t,0≤currentSlope k c rho y (Real.exp t)*Real.exp t :=
    fun t => mul_nonneg (currentSlope_nonneg hk hc hrho (Real.exp_pos t) hy) (Real.exp_pos t).le
  have hm := monotone_of_hasDerivAt_nonneg hder hnn
  have hh := hm (Real.log_le_log hu huv)
  simpa only [Real.exp_log hu,Real.exp_log hv] using hh

#print axioms scalarMap_current_derivative
#print axioms scalarMap_current_monotone
end
end BDRS.TwoRow.Reciprocal
