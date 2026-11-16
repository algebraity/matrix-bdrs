import InputLogCosh
import RowRatio

namespace BDRS.TwoRow.OutputGap
open BDRS.TwoRow BDRS.BoundedMoments
open scoped BigOperators
noncomputable section
set_option maxHeartbeats 0
variable {J : Type*} [Fintype J] [Nonempty J]

def ordinary (k a : J → ℝ) (x : ℝ) : ℝ := ∑ j,a j/(1+k j*x)
def extrapolated (k a : J → ℝ) (x y : ℝ) : ℝ := ∑ j,a j*(1+k j*y)/(1+k j*x)^2
def momentRatio (k a : J → ℝ) (x y : ℝ) : ℝ :=
  extrapolated k a x y*ordinary k a y/(ordinary k a x)^2

lemma ordinary_pos {k a : J → ℝ} {x : ℝ}
    (hk : ∀ j,0<k j) (ha : ∀ j,0<a j) (hx : 0<x) : 0<ordinary k a x := by
  apply Finset.sum_pos _ Finset.univ_nonempty
  intro j _
  exact div_pos (ha j) (by nlinarith [mul_pos (hk j) hx])

lemma extrapolated_pos {k a : J → ℝ} {x y : ℝ}
    (hk : ∀ j,0<k j) (ha : ∀ j,0<a j) (hx : 0<x) (hy : 0<y) :
    0<extrapolated k a x y := numerator_pos hk ha hx hy

lemma scaled_ratio_between {k x y : ℝ} (hk : 0<k) (hx : 0<x) (hy : 0<y) :
    min x y ≤ x*(1+k*y)/(1+k*x) ∧ x*(1+k*y)/(1+k*x) ≤ max x y := by
  have hd : 0<1+k*x := by nlinarith [mul_pos hk hx]
  rcases le_total x y with h | h
  · rw [min_eq_left h,max_eq_right h]
    constructor
    · apply (le_div_iff₀ hd).2
      nlinarith [mul_le_mul_of_nonneg_left h (mul_nonneg hx.le hk.le)]
    · apply (div_le_iff₀ hd).2
      nlinarith
  · rw [min_eq_right h,max_eq_left h]
    constructor
    · apply (le_div_iff₀ hd).2
      nlinarith
    · apply (div_le_iff₀ hd).2
      nlinarith [mul_le_mul_of_nonneg_left h (mul_nonneg hx.le hk.le)]

/-- The actual current-weighted reciprocal product pays one sharp cap. -/
theorem momentRatio_bounds {k a : J → ℝ} {x y : ℝ}
    (hk : ∀ j,0<k j) (ha : ∀ j,0<a j) (hx : 0<x) (hy : 0<y) :
    1≤momentRatio k a x y ∧ momentRatio k a x y≤cap x y := by
  let W := ordinary k a x
  let omega : J → ℝ := fun j => (a j/(1+k j*x))/W
  let s : J → ℝ := fun j => x*(1+k j*y)/(1+k j*x)
  have hW : 0<W := ordinary_pos hk ha hx
  have hdx : ∀ j,0<1+k j*x := fun j => by nlinarith [mul_pos (hk j) hx]
  have hdy : ∀ j,0<1+k j*y := fun j => by nlinarith [mul_pos (hk j) hy]
  have hw : ∀ j,0<omega j := fun j => div_pos (div_pos (ha j) (hdx j)) hW
  have hws : ∑ j,omega j=1 := by
    dsimp only [omega]
    rw [←Finset.sum_div]
    exact div_self (ne_of_gt hW)
  have hfirst : (∑ j,omega j*s j)=(x/W)*extrapolated k a x y := by
    change (∑ j,omega j*s j)=(x/W)*(∑ j,a j*(1+k j*y)/(1+k j*x)^2)
    rw [Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro j _
    dsimp only [omega,s]
    field_simp [ne_of_gt hW,ne_of_gt (hdx j)]
    <;> ring
  have hsecond : (∑ j,omega j/s j)=(1/(x*W))*ordinary k a y := by
    change (∑ j,omega j/s j)=(1/(x*W))*(∑ j,a j/(1+k j*y))
    rw [Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro j _
    dsimp only [omega,s]
    field_simp [ne_of_gt hx,ne_of_gt hW,ne_of_gt (hdx j),ne_of_gt (hdy j)]
    <;> ring
  have hid : (∑ j,omega j*s j)*(∑ j,omega j/s j)=momentRatio k a x y := by
    rw [hfirst,hsecond]
    unfold momentRatio
    change (x/W*extrapolated k a x y)*(1/(x*W)*ordinary k a y)=
      extrapolated k a x y*ordinary k a y/W^2
    field_simp [ne_of_gt hx,ne_of_gt hW]
    <;> ring
  have hb := reciprocal_product_bounds hw hws (lt_min hx hy)
    (fun j => scaled_ratio_between (hk j) hx hy)
  have hcap : cap (min x y) (max x y)=cap x y := by
    rcases le_total x y with h | h
    · rw [min_eq_left h,max_eq_right h]
    · rw [min_eq_right h,max_eq_left h]
      unfold cap
      ring
  rwa [hid,hcap] at hb

lemma scalarMap_extrapolated (k c : J → ℝ) (rho x y : ℝ) :
    scalarMap k c rho x y=
      rho*extrapolated k c x y/extrapolated k (fun j => c j*k j) x y := rfl

lemma scalarMap_diagonal {k c : J → ℝ} {rho x : ℝ}
    (hk : ∀ j,0<k j) (hx : 0<x) :
    scalarMap k c rho x x=rho*ordinary k c x/ordinary k (fun j => c j*k j) x := by
  have hN (a : J → ℝ) : extrapolated k a x x=ordinary k a x := by
    apply Finset.sum_congr rfl
    intro j _
    have hd : 0<1+k j*x := by nlinarith [mul_pos (hk j) hx]
    field_simp [ne_of_gt hd]
  rw [scalarMap_extrapolated,hN,hN]

/-- The two reciprocal products are those of the SAME physical F and its own diagonal. -/
theorem actual_output_ratio {k c : J → ℝ} {rho x y : ℝ}
    (hk : ∀ j,0<k j) (hc : ∀ j,0<c j) (hrho : 0<rho)
    (hx : 0<x) (hy : 0<y) :
    scalarMap k c rho x y*scalarMap k c rho y y/(scalarMap k c rho x x)^2=
      momentRatio k c x y/momentRatio k (fun j => c j*k j) x y := by
  have hck : ∀ j,0<c j*k j := fun j => mul_pos (hc j) (hk j)
  have hW0 := ordinary_pos hk hc hx
  have hW1 := ordinary_pos hk hck hx
  have hWy := ordinary_pos hk hck hy
  have hN := extrapolated_pos hk hck hx hy
  rw [scalarMap_extrapolated,scalarMap_diagonal hk hy,scalarMap_diagonal hk hx]
  unfold momentRatio
  field_simp [ne_of_gt hrho,ne_of_gt hW0,ne_of_gt hW1,ne_of_gt hWy,ne_of_gt hN]
  <;> ring

/-- A one-step output error for the literal physical scalar map; no decay is asserted. -/
theorem scalarMap_output_log_error_le {k c : J → ℝ} {rho x y : ℝ}
    (hk : ∀ j,0<k j) (hc : ∀ j,0<c j) (hrho : 0<rho)
    (hx : 0<x) (hy : 0<y) :
    |Real.log (scalarMap k c rho x y)-2*Real.log (scalarMap k c rho x x)+
      Real.log (scalarMap k c rho y y)|≤Real.log (cap x y) := by
  have hck : ∀ j,0<c j*k j := fun j => mul_pos (hc j) (hk j)
  obtain ⟨ha,haC⟩ := momentRatio_bounds hk hc hx hy
  obtain ⟨hb,hbC⟩ := momentRatio_bounds hk hck hx hy
  have hap : 0<momentRatio k c x y := zero_lt_one.trans_le ha
  have hbp : 0<momentRatio k (fun j => c j*k j) x y := zero_lt_one.trans_le hb
  have hxy := scalarMap_pos hk hc hrho hx hy
  have hxx := scalarMap_pos hk hc hrho hx hx
  have hyy := scalarMap_pos hk hc hrho hy hy
  have hl := congrArg Real.log (actual_output_ratio hk hc hrho hx hy)
  rw [Real.log_div (ne_of_gt (mul_pos hxy hyy)) (pow_ne_zero 2 (ne_of_gt hxx)),
    Real.log_mul (ne_of_gt hxy) (ne_of_gt hyy),Real.log_pow,
    Real.log_div (ne_of_gt hap) (ne_of_gt hbp)] at hl
  norm_num only [Nat.cast_ofNat] at hl
  have heq : Real.log (scalarMap k c rho x y)-2*Real.log (scalarMap k c rho x x)+
      Real.log (scalarMap k c rho y y)=
      Real.log (momentRatio k c x y)-Real.log (momentRatio k (fun j => c j*k j) x y) := by linarith
  rw [heq]
  have ha0 := Real.log_nonneg ha
  have hb0 := Real.log_nonneg hb
  have ha1 := Real.log_le_log hap haC
  have hb1 := Real.log_le_log hbp hbC
  exact abs_le.2 ⟨by linarith,by linarith⟩

theorem scalarMap_output_log_error_log_cosh {k c : J → ℝ} {rho x y : ℝ}
    (hk : ∀ j,0<k j) (hc : ∀ j,0<c j) (hrho : 0<rho)
    (hx : 0<x) (hy : 0<y) :
    |Real.log (scalarMap k c rho x y)-2*Real.log (scalarMap k c rho x x)+
      Real.log (scalarMap k c rho y y)|≤
        2*Real.log (Real.cosh ((Real.log x-Real.log y)/2)) := by
  have hh := scalarMap_output_log_error_le hk hc hrho hx hy
  have hcap : cap x y=cap y x := by unfold cap; ring
  rw [hcap,BDRS.RowTransposeComparison.log_cap_eq_two_log_cosh hy hx] at hh
  exact hh

theorem scalarMap_output_log_error_quadratic {k c : J → ℝ} {rho x y : ℝ}
    (hk : ∀ j,0<k j) (hc : ∀ j,0<c j) (hrho : 0<rho)
    (hx : 0<x) (hy : 0<y) :
    |Real.log (scalarMap k c rho x y)-2*Real.log (scalarMap k c rho x x)+
      Real.log (scalarMap k c rho y y)|≤(Real.log x-Real.log y)^2/4 := by
  have hh := scalarMap_output_log_error_le hk hc hrho hx hy
  have hcap : cap x y=cap y x := by unfold cap; ring
  rw [hcap] at hh
  exact hh.trans (BDRS.RowTransposeComparison.log_cap_le_quadratic hy hx)

#print axioms momentRatio_bounds
#print axioms actual_output_ratio
#print axioms scalarMap_output_log_error_le
#print axioms scalarMap_output_log_error_log_cosh
#print axioms scalarMap_output_log_error_quadratic
end
end BDRS.TwoRow.OutputGap
