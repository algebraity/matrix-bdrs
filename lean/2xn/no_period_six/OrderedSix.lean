import QuarticSixSeparator
import DualSixTemporalOrder
import CurrentMonotonicity

namespace BDRS.TwoRow.NoSix
open BDRS.TwoRow BDRS.TwoRow.Reciprocal
open scoped BigOperators
noncomputable section
set_option maxHeartbeats 0
variable {J : Type*} [Fintype J] [Nonempty J]

lemma response_separator_identity {a b c d e f rho k : ℝ}
    (hb : 0<b) (he : 0<e) (hk : 0<k) :
    b*d*response rho a b c k-c*e*response rho d e f k=
      quartic a b c d e f rho k/((1+k*b)^2*(1+k*e)^2) := by
  have hdb : 0<1+k*b := by nlinarith [mul_pos hk hb]
  have hde : 0<1+k*e := by nlinarith [mul_pos hk he]
  unfold response quartic
  field_simp [ne_of_gt hdb,ne_of_gt hde]
  <;> ring

/-- The two strict products are consequences of the SAME actual physical updates. -/
theorem ordered_products {k mass : J → ℝ} {rho a b c d e f : ℝ}
    (hk : ∀ j,0<k j) (hmass : ∀ j,0<mass j) (hrho : 0<rho)
    (C : BDRS.DualSixTemporalOrder.Cycle (scalarMap k mass rho) a b c d e f)
    (haf : a≤f) (hfb : f<b) (hbe : b<e) (hec : e<c) (hcd : c≤d) :
    b*f<a*e ∧ b*d<c*e := by
  constructor
  · have hm := scalarMap_current_monotone hk hmass hrho C.pf C.pa haf
    have hp := scalarMap_previous_product_strict hk hmass hrho C.pf C.pf (hfb.trans hbe)
    have hh := (mul_le_mul_of_nonneg_left hm C.pf.le).trans_lt hp
    rw [C.s0,C.s5] at hh
    simpa only [mul_comm] using hh
  · have hp := scalarMap_previous_product_strict hk hmass hrho C.pc C.pb (hbe.trans hec)
    have hm := scalarMap_current_monotone hk hmass hrho C.pc C.pc hcd
    have hh := hp.trans_le (mul_le_mul_of_nonneg_left hm C.pc.le)
    rw [C.s2,C.s3] at hh
    exact hh

/-- The strict positive quartic contradicts the two opposite actual phase means. -/
theorem no_ordered_six {k mass : J → ℝ} {rho a b c d e f : ℝ}
    (hk : ∀ j,0<k j) (hmass : ∀ j,0<mass j) (hrho : 0<rho)
    (C : BDRS.DualSixTemporalOrder.Cycle (scalarMap k mass rho) a b c d e f)
    (haf : a≤f) (hfb : f<b) (hbe : b<e) (hec : e<c) (hcd : c≤d) : False := by
  obtain ⟨hbf,hbd⟩ := ordered_products hk hmass hrho C haf hfb hbe hec hcd
  have h1 := (scalarMap_eq_iff_column_equation hk hmass C.pb C.pa).1 C.s1
  have h4 := (scalarMap_eq_iff_column_equation hk hmass C.pe C.pd).1 C.s4
  have hsep : ∀ j,0<b*d*response rho a b c (k j)-c*e*response rho d e f (k j) := by
    intro j
    rw [response_separator_identity C.pb C.pe (hk j)]
    apply div_pos (quartic_positive C.pa haf hfb hbe hec hcd hbf hbd hrho (hk j))
    exact mul_pos (sq_pos_of_pos (by nlinarith [mul_pos (hk j) C.pb]))
      (sq_pos_of_pos (by nlinarith [mul_pos (hk j) C.pe]))
  have hpos : 0<∑ j,mass j*(b*d*response rho a b c (k j)-c*e*response rho d e f (k j)) :=
    Finset.sum_pos (fun j _ => mul_pos (hmass j) (hsep j)) Finset.univ_nonempty
  have hzero : (∑ j,mass j*(b*d*response rho a b c (k j)-c*e*response rho d e f (k j)))=0 := by
    calc
      _ = b*d*(∑ j,mass j*response rho a b c (k j))-
          c*e*(∑ j,mass j*response rho d e f (k j)) := by
        rw [Finset.mul_sum,Finset.mul_sum,←Finset.sum_sub_distrib]
        apply Finset.sum_congr rfl
        intro j _
        ring
      _ = 0 := by rw [h1,h4]; ring
  rw [hzero] at hpos
  linarith

#print axioms ordered_products
#print axioms no_ordered_six
end
end BDRS.TwoRow.NoSix
