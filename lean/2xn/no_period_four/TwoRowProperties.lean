import ColumnEquations
import TwoColumn

namespace BDRS.TwoRow
open BDRS.Cycle BDRS.ProjectiveReduction
open scoped BigOperators
noncomputable section
variable {J : Type*} [Fintype J] [Nonempty J]

def moment0 (k c : J → ℝ) (x : ℝ) : ℝ := ∑ j, c j/(1+k j*x)^2
def moment1 (k c : J → ℝ) (x : ℝ) : ℝ := ∑ j, c j*k j/(1+k j*x)^2
def moment2 (k c : J → ℝ) (x : ℝ) : ℝ := ∑ j, c j*(k j)^2/(1+k j*x)^2

lemma moments_pos {k c : J → ℝ} {x : ℝ}
    (hk : ∀ j, 0 < k j) (hc : ∀ j, 0 < c j) (hx : 0 < x) :
    0 < moment0 k c x ∧ 0 < moment1 k c x ∧ 0 < moment2 k c x := by
  have hp : ∀ j, 0 < (1+k j*x)^2 := fun j => sq_pos_of_pos (by nlinarith [mul_pos (hk j) hx])
  refine ⟨Finset.sum_pos (fun j _ => div_pos (hc j) (hp j)) Finset.univ_nonempty,
    Finset.sum_pos (fun j _ => div_pos (mul_pos (hc j) (hk j)) (hp j)) Finset.univ_nonempty,
    Finset.sum_pos (fun j _ => div_pos (mul_pos (hc j) (sq_pos_of_pos (hk j))) (hp j)) Finset.univ_nonempty⟩

lemma moment_variance_nonneg {k c : J → ℝ} {x : ℝ}
    (hk : ∀ j, 0 < k j) (hc : ∀ j, 0 < c j) (hx : 0 < x) :
    0 ≤ moment0 k c x*moment2 k c x-(moment1 k c x)^2 := by
  have hw : ∀ j, 0 < c j/(1+k j*x)^2 := fun j =>
    div_pos (hc j) (sq_pos_of_pos (by nlinarith [mul_pos (hk j) hx]))
  have h := BDRS.TwoColumn.variance_nonneg (a:=k) hw
  simpa only [BDRS.TwoColumn.mass,moment0,moment1,moment2,mul_div_right_comm] using h

lemma scalarMap_fraction (k c : J → ℝ) (rho x y : ℝ) :
    scalarMap k c rho x y = rho*(moment0 k c x+y*moment1 k c x)/(moment1 k c x+y*moment2 k c x) := by
  have hN : numerator k c x y = moment0 k c x+y*moment1 k c x := by
    unfold numerator moment0 moment1
    rw [Finset.mul_sum,←Finset.sum_add_distrib]
    apply Finset.sum_congr rfl
    intro j _
    ring
  have hD : denominator k c x y = moment1 k c x+y*moment2 k c x := by
    unfold denominator moment1 moment2
    rw [Finset.mul_sum,←Finset.sum_add_distrib]
    apply Finset.sum_congr rfl
    intro j _
    ring
  unfold scalarMap
  rw [hN,hD]

theorem scalarMap_previous_antitone {k c : J → ℝ} {rho x u v : ℝ}
    (hk : ∀ j, 0 < k j) (hc : ∀ j, 0 < c j) (hrho : 0 < rho)
    (hx : 0 < x) (hu : 0 < u) (huv : u ≤ v) :
    scalarMap k c rho x v ≤ scalarMap k c rho x u := by
  obtain ⟨hA,hB,hC⟩ := moments_pos hk hc hx
  have hv : 0 < v := hu.trans_le huv
  rw [scalarMap_fraction,scalarMap_fraction]
  apply (div_le_div_iff₀ (by positivity : 0 < moment1 k c x+v*moment2 k c x)
    (by positivity : 0 < moment1 k c x+u*moment2 k c x)).2
  have hvariance := moment_variance_nonneg hk hc hx
  have hnonneg := mul_nonneg (sub_nonneg.2 huv) hvariance
  have h := mul_nonneg hrho.le hnonneg
  nlinarith

theorem scalarMap_previous_product_strict {k c : J → ℝ} {rho x u v : ℝ}
    (hk : ∀ j, 0 < k j) (hc : ∀ j, 0 < c j) (hrho : 0 < rho)
    (hx : 0 < x) (hu : 0 < u) (huv : u < v) :
    u*scalarMap k c rho x u < v*scalarMap k c rho x v := by
  obtain ⟨hA,hB,hC⟩ := moments_pos hk hc hx
  have hv : 0 < v := hu.trans huv
  rw [scalarMap_fraction,scalarMap_fraction]
  simp only [←mul_div_assoc]
  apply (div_lt_div_iff₀ (by positivity : 0 < moment1 k c x+u*moment2 k c x)
    (by positivity : 0 < moment1 k c x+v*moment2 k c x)).2
  have hbracket : 0 < moment0 k c x*moment1 k c x+(u+v)*(moment1 k c x)^2+
      u*v*moment1 k c x*moment2 k c x := by positivity
  have hpos := mul_pos hrho (mul_pos (sub_pos.2 huv) hbracket)
  nlinarith

#print axioms scalarMap_previous_antitone
#print axioms scalarMap_previous_product_strict
end
end BDRS.TwoRow
