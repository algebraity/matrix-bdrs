import PhysicalConditionalMoments

namespace BDRS.ConditionalMoments
open BDRS.TwoRow BDRS.TwoRow.OutputGap
noncomputable section
set_option maxHeartbeats 0
variable {J : Type*} [Fintype J] [Nonempty J]

def actualDefect (k c : J → ℝ) (rho x y : ℝ) : ℝ :=
  Real.log (scalarMap k c rho x y)-2*Real.log (scalarMap k c rho x x)+
    Real.log (scalarMap k c rho y y)

theorem actualDefect_at_diagonal (k c : J → ℝ) (rho x : ℝ) :
    actualDefect k c rho x x=0 := by unfold actualDefect; ring

theorem actualDefect_identity {k c : J → ℝ} {rho x y : ℝ}
    (hk : ∀ j,0<k j) (hc : ∀ j,0<c j) (hrho : 0<rho) (hx : 0<x) (hy : 0<y) :
    actualDefect k c rho x y=
      Real.log (momentRatio k c x y)-Real.log (momentRatio k (fun j => c j*k j) x y) := by
  have hck : ∀ j,0<c j*k j := fun j => mul_pos (hc j) (hk j)
  have hp := zero_lt_one.trans_le (momentRatio_bounds hk hc hx hy).1
  have hq := zero_lt_one.trans_le (momentRatio_bounds hk hck hx hy).1
  have hxy := scalarMap_pos hk hc hrho hx hy
  have hxx := scalarMap_pos hk hc hrho hx hx
  have hyy := scalarMap_pos hk hc hrho hy hy
  have hh := congrArg Real.log (actual_output_ratio hk hc hrho hx hy)
  rw [Real.log_div (ne_of_gt (mul_pos hxy hyy)) (pow_ne_zero 2 (ne_of_gt hxx)),
    Real.log_mul (ne_of_gt hxy) (ne_of_gt hyy),Real.log_pow,
    Real.log_div (ne_of_gt hp) (ne_of_gt hq)] at hh
  norm_num only [Nat.cast_ofNat] at hh
  unfold actualDefect
  linarith

/-- Away from the forced diagonal zero, this is the sign of the actual
output defect of the same physical map, at any positive row ratio. -/
theorem actualDefect_positive_iff {k c : J → ℝ} {rho x y : ℝ}
    (hk : ∀ j,0<k j) (hc : ∀ j,0<c j) (hrho : 0<rho) (hx : 0<x) (hy : 0<y)
    (hrich : ∃ i j,k i≠k j) (hxy : x≠y) :
    0<actualDefect k c rho x y ↔ 0<reducedSign k c x y := by
  have hck : ∀ j,0<c j*k j := fun j => mul_pos (hc j) (hk j)
  have hp := zero_lt_one.trans_le (momentRatio_bounds hk hc hx hy).1
  have hq := zero_lt_one.trans_le (momentRatio_bounds hk hck hx hy).1
  have hd := physical_minor_pos hk hc hx hy hrich
  have hW := ordinary_pos hk hck hx
  have hscale : 0<(x-y)^2*minor (physicalMoment k c x y) 0/
      (ordinary k (fun j => c j*k j) x)^2 :=
    div_pos (mul_pos (sq_pos_of_ne_zero (sub_ne_zero.2 hxy)) hd) (sq_pos_of_pos hW)
  rw [actualDefect_identity hk hc hrho hx hy,sub_pos,Real.log_lt_log_iff hq hp]
  constructor
  · intro hh
    have hdiff := sub_pos.2 hh
    rw [physical_kappa_factorization hk hc hx hy hrich] at hdiff
    exact pos_of_mul_pos_right hdiff hscale.le
  · intro hh
    have hdiff := mul_pos hscale hh
    rw [←physical_kappa_factorization hk hc hx hy hrich] at hdiff
    exact sub_pos.1 hdiff

theorem actualDefect_negative_iff {k c : J → ℝ} {rho x y : ℝ}
    (hk : ∀ j,0<k j) (hc : ∀ j,0<c j) (hrho : 0<rho) (hx : 0<x) (hy : 0<y)
    (hrich : ∃ i j,k i≠k j) (hxy : x≠y) :
    actualDefect k c rho x y<0 ↔ reducedSign k c x y<0 := by
  have hck : ∀ j,0<c j*k j := fun j => mul_pos (hc j) (hk j)
  have hp := zero_lt_one.trans_le (momentRatio_bounds hk hc hx hy).1
  have hq := zero_lt_one.trans_le (momentRatio_bounds hk hck hx hy).1
  have hd := physical_minor_pos hk hc hx hy hrich
  have hW := ordinary_pos hk hck hx
  have hscale : 0<(x-y)^2*minor (physicalMoment k c x y) 0/
      (ordinary k (fun j => c j*k j) x)^2 :=
    div_pos (mul_pos (sq_pos_of_ne_zero (sub_ne_zero.2 hxy)) hd) (sq_pos_of_pos hW)
  rw [actualDefect_identity hk hc hrho hx hy,sub_neg,Real.log_lt_log_iff hp hq]
  constructor
  · intro hh
    have hdiff := sub_neg.2 hh
    rw [physical_kappa_factorization hk hc hx hy hrich] at hdiff
    exact neg_of_mul_neg_right hdiff hscale.le
  · intro hh
    have hdiff := mul_neg_of_pos_of_neg hscale hh
    rw [←physical_kappa_factorization hk hc hx hy hrich] at hdiff
    exact sub_neg.1 hdiff

theorem positive_defect_propagates_in_lag {k c : J → ℝ} {rho x u v : ℝ}
    (hk : ∀ j,0<k j) (hc : ∀ j,0<c j) (hrho : 0<rho)
    (hx : 0<x) (hu : 0<u) (huv : u<v)
    (hrich : ∃ i j l,k i≠k j ∧ k i≠k l ∧ k j≠k l)
    (hxu : x≠u) (hxv : x≠v) (hpos : 0<actualDefect k c rho x u) :
    0<actualDefect k c rho x v := by
  obtain ⟨i,j,l,hij,hil,hjl⟩ := hrich
  have hru := (actualDefect_positive_iff hk hc hrho hx hu ⟨i,j,hij⟩ hxu).1 hpos
  have hrv := reducedSign_strict_lag hk hc hx hu huv ⟨i,j,l,hij,hil,hjl⟩
  exact (actualDefect_positive_iff hk hc hrho hx (hu.trans huv) ⟨i,j,hij⟩ hxv).2 (hru.trans hrv)

/-- The p=1 specialization differentiates the SAME physical lag family. -/
theorem physicalRatio_lag_derivative {k c : J → ℝ} {x y : ℝ}
    (hk : ∀ j,0<k j) (hc : ∀ j,0<c j) (hx : 0<x) (hy : 0<y)
    (hrich : ∃ i j,k i≠k j) :
    HasDerivAt (fun v => physicalRatio k c x v)
      (-powerMoment k (fun j => c j/(1+k j*x)^2) 0 y 1*
        hankel (powerMoment k (fun j => c j/(1+k j*x)^2) 2 y)/
        (minor (powerMoment k (fun j => c j/(1+k j*x)^2) 1 y) 0)^2) y := by
  let a : J → ℝ := fun j => c j/(1+k j*x)^2
  have ha : ∀ j,0<a j := fun j => div_pos (hc j)
    (sq_pos_of_pos (by nlinarith [mul_pos (hk j) hx]))
  have hfun : (fun v => physicalRatio k c x v)=powerRatio k a 1 := by
    funext v
    unfold physicalRatio powerRatio
    rw [physicalMoment_power_lag]
  rw [hfun]
  simpa only [Nat.reduceAdd,Nat.reduceSub,Nat.cast_one,neg_one_mul] using
    powerRatio_derivative hk ha hy (show 1≤(1:ℕ) by norm_num) hrich

/-- The p=2 specialization differentiates the SAME physical current family. -/
theorem physicalRatio_current_derivative {k c : J → ℝ} {x y : ℝ}
    (hk : ∀ j,0<k j) (hc : ∀ j,0<c j) (hx : 0<x) (hy : 0<y)
    (hrich : ∃ i j,k i≠k j) :
    HasDerivAt (fun v => physicalRatio k c v y)
      (-2*powerMoment k (fun j => c j/(1+k j*y)) 1 x 1*
        hankel (powerMoment k (fun j => c j/(1+k j*y)) 3 x)/
        (minor (powerMoment k (fun j => c j/(1+k j*y)) 2 x) 0)^2) x := by
  let a : J → ℝ := fun j => c j/(1+k j*y)
  have ha : ∀ j,0<a j := fun j => div_pos (hc j)
    (by nlinarith [mul_pos (hk j) hy])
  have hfun : (fun v => physicalRatio k c v y)=powerRatio k a 2 := by
    funext v
    unfold physicalRatio powerRatio
    rw [physicalMoment_power_current]
  rw [hfun]
  simpa only [Nat.reduceAdd,Nat.reduceSub,Nat.cast_ofNat] using
    powerRatio_derivative hk ha hx (show 1≤(2:ℕ) by norm_num) hrich

#print axioms actualDefect_identity
#print axioms actualDefect_positive_iff
#print axioms actualDefect_negative_iff
#print axioms positive_defect_propagates_in_lag
#print axioms physicalRatio_lag_derivative
#print axioms physicalRatio_current_derivative
end
end BDRS.ConditionalMoments
