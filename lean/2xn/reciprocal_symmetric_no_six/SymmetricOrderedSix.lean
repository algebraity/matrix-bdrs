import SymmetricCrossing
import CurrentMonotonicity

namespace BDRS.TwoRow.Reciprocal
open BDRS.TwoRow
open scoped BigOperators
noncomputable section
set_option maxHeartbeats 0
variable {J : Type*} [Fintype J] [Nonempty J]

lemma scalarMap_all_one {k c : J → ℝ} (hk : ∀ j,k j=1) (hc : ∀ j,0<c j)
    {x y : ℝ} (hx : 0<x) (hy : 0<y) : scalarMap k c 1 x y=1 := by
  have hp : ∀ j,0<k j := fun j => by rw [hk j]; norm_num
  have hid : numerator k c x y=denominator k c x y := by
    unfold numerator denominator
    apply Finset.sum_congr rfl
    intro j hj
    rw [hk j]
    ring
  unfold scalarMap
  rw [one_mul,hid,div_self (ne_of_gt (denominator_pos hp hc hx hy))]

/-- Two actual phases force the left lag product, without a lag-root premise. -/
theorem left_lag_product {k c : J → ℝ} {rho a b e f : ℝ}
    (hk : ∀ j,0<k j) (hc : ∀ j,0<c j) (hrho : 0<rho)
    (ha : 0<a) (hf : 0<f) (haf : a≤f) (hfe : f<e)
    (h0 : scalarMap k c rho a f=b) (h5 : scalarMap k c rho f e=a) : b*f<a*e := by
  have hm := scalarMap_current_monotone hk hc hrho hf ha haf
  rw [h0] at hm
  have hp := scalarMap_previous_product_strict hk hc hrho hf hf hfe
  rw [h5] at hp
  calc
    b*f=f*b := by ring
    _ ≤f*scalarMap k c rho f f := mul_le_mul_of_nonneg_left hm hf.le
    _ <e*a := hp
    _ =a*e := by ring

/-- The right lag product uses the same current monotonicity and strict lag product. -/
theorem right_lag_product {k c : J → ℝ} {rho b c0 d e : ℝ}
    (hk : ∀ j,0<k j) (hc : ∀ j,0<c j) (hrho : 0<rho)
    (hb : 0<b) (hbc : b<c0) (hcd : c0≤d)
    (h2 : scalarMap k c rho c0 b=d) (h3 : scalarMap k c rho d c0=e) : b*d<c0*e := by
  have hc0 : 0<c0 := hb.trans hbc
  have hp := scalarMap_previous_product_strict hk hc hrho hc0 hb hbc
  rw [h2] at hp
  have hm := scalarMap_current_monotone hk hc hrho hc0 hc0 hcd
  rw [h3] at hm
  exact hp.trans_le (mul_le_mul_of_nonneg_left hm hc0.le)

lemma positive_four_term_contradiction {a b c d e f : ℝ}
    (ha : 0<a) (hb : 0<b) (hc : 0<c) (hd : 0<d) (he : 0<e) (hf : 0<f)
    (hleft : b*f<a*e) (hright : b*d<c*e) (hup : a*c<b^2) (hdown : e^2<d*f) : False := by
  have h1 : 0<c*e*(a*e-b*f) := by positivity
  have h2 : 0<b*f*(c*e-b*d) := by positivity
  have h3 : 0<(b^2-a*c)*d*f := by positivity
  have h4 : 0<a*c*(d*f-e^2) := by positivity
  have hid : c*e*(a*e-b*f)+b*f*(c*e-b*d)+(b^2-a*c)*d*f+a*c*(d*f-e^2)=0 := by ring
  linarith

/-- Exact ordered physical six-profile exclusion, allowing the endpoint repeats a=f and c=d. -/
theorem no_ordered_six_profile {k mass : J → ℝ}
    (hk : ∀ j,0<k j) (hmass : ∀ j,0<mass j) (hs : SymmetricMeasure k mass)
    {a b c d e f : ℝ}
    (ha : 0<a) (hb : 0<b) (hc : 0<c) (hd : 0<d) (he : 0<e) (hf : 0<f)
    (haf : a≤f) (hfb : f<b) (hb1 : b<1) (he1 : 1<e) (hec : e<c) (hcd : c≤d)
    (h0 : scalarMap k mass 1 a f=b) (h1 : scalarMap k mass 1 b a=c)
    (h2 : scalarMap k mass 1 c b=d) (h3 : scalarMap k mass 1 d c=e)
    (h4 : scalarMap k mass 1 e d=f) (h5 : scalarMap k mass 1 f e=a) : False := by
  have hn : ∃ j,k j≠1 := by
    by_contra hnot
    push_neg at hnot
    have hh := scalarMap_all_one hnot hmass hb ha
    rw [h1] at hh
    linarith
  have hfe : f<e := by linarith
  have hbc : b<c := by linarith
  have hleft := left_lag_product hk hmass (by norm_num : (0:ℝ)<1) ha hf haf hfe h0 h5
  have hright := right_lag_product hk hmass (by norm_num : (0:ℝ)<1) hb hbc hcd h2 h3
  have hup := upward_crossing_product hk hmass hs hn hb ha hb1 (by linarith : 1<c) h1
  have hdown := downward_crossing_product hk hmass hs hn he1 hd hf (by linarith : f<1) h4
  exact positive_four_term_contradiction ha hb hc hd he hf hleft hright hup hdown

/-- The proposed antiperiodic family supplies its order directly; no general normalization theorem is used. -/
theorem no_strict_antiperiodic_word {k mass : J → ℝ}
    (hk : ∀ j,0<k j) (hmass : ∀ j,0<mass j) (hs : SymmetricMeasure k mass)
    {b c d : ℝ} (hb1 : 1<b) (hbc : b<c) (hcd : c<d)
    (h0 : scalarMap k mass 1 (1/d) (1/c)=1/b)
    (h1 : scalarMap k mass 1 (1/b) (1/d)=c)
    (h2 : scalarMap k mass 1 c (1/b)=d) : False := by
  have hb : 0<b := by linarith
  have hc : 0<c := by linarith
  have hd : 0<d := by linarith
  have hib : 0<1/b := one_div_pos.mpr hb
  have hic : 0<1/c := one_div_pos.mpr hc
  have hid : 0<1/d := one_div_pos.mpr hd
  have h3 : scalarMap k mass 1 d c=b := by
    simpa only [one_div_one_div] using reciprocal_update hk hmass hs hid hic hib h0
  have h4 : scalarMap k mass 1 b d=1/c := by
    simpa only [one_div_one_div] using reciprocal_update hk hmass hs hib hid hc h1
  have h5 : scalarMap k mass 1 (1/c) b=1/d := by
    simpa only [one_div_one_div] using reciprocal_update hk hmass hs hc hib hd h2
  have had : 1/d≤1/c := (div_le_div_iff₀ hd hc).mpr (by linarith)
  have hfb : 1/c<1/b := (div_lt_div_iff₀ hc hb).mpr (by linarith)
  have hbi : 1/b<1 := (div_lt_one hb).mpr hb1
  exact no_ordered_six_profile hk hmass hs hid hib hc hd hb hic
    had hfb hbi hb1 hbc hcd.le h0 h1 h2 h3 h4 h5

#print axioms left_lag_product
#print axioms right_lag_product
#print axioms no_ordered_six_profile
#print axioms no_strict_antiperiodic_word
end
end BDRS.TwoRow.Reciprocal
