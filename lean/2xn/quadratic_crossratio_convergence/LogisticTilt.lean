import SharpStochastic
import Mathlib.Tactic

namespace BDRS.TwoRow.Quadratic
open scoped BigOperators
noncomputable section
set_option maxHeartbeats 0
variable {J : Type*} [Fintype J] [Nonempty J]

def logistic (k z : ℝ) : ℝ := k*z/(1+k*z)

lemma logistic_monotone {a b z : ℝ} (ha : 0<a) (hz : 0<z) (hab : a≤b) :
    logistic a z≤logistic b z := by
  have hb : 0<b := ha.trans_le hab
  have hda : 0<1+a*z := by nlinarith [mul_pos ha hz]
  have hdb : 0<1+b*z := by nlinarith [mul_pos hb hz]
  unfold logistic
  apply (div_le_div_iff₀ hda hdb).2
  nlinarith [mul_nonneg (sub_nonneg.2 hab) hz.le]

lemma logistic_width {a z : ℝ} (ha : 0<a) (hz : 0<z) :
    logistic ((26/5:ℝ)^2*a) z-logistic a z≤(21/31:ℝ) := by
  have hda : 0<1+a*z := by nlinarith [mul_pos ha hz]
  have hdb : 0<1+(26/5:ℝ)^2*a*z := by positivity
  have hid : (21/31:ℝ)-(logistic ((26/5:ℝ)^2*a) z-logistic a z)=
      (21/31:ℝ)*(1-(26/5:ℝ)*a*z)^2/((1+a*z)*(1+(26/5:ℝ)^2*a*z)) := by
    unfold logistic
    field_simp [ne_of_gt hda,ne_of_gt hdb]
    <;> ring
  have hn : 0≤(21/31:ℝ)*(1-(26/5:ℝ)*a*z)^2/
      ((1+a*z)*(1+(26/5:ℝ)^2*a*z)) := by positivity
  rw [←hid] at hn
  linarith

/-- The sharp probability bound applied to a physical positive tilt and a
logistic interval pays two factors of the same contrast rate. -/
theorem tilted_logistic_upper {k w : J → ℝ} {z : ℝ}
    (hk : ∀ j,0<k j) (hw : ∀ j,0<w j) (hz : 0<z)
    (hspread : ∀ i j,k i≤(26/5:ℝ)^2*k j) :
    (∑ j,w j*k j*logistic (k j) z)/(∑ j,w j*k j)-
      (∑ j,w j*logistic (k j) z)/(∑ j,w j)≤(21/31:ℝ)^2 := by
  classical
  let W : ℝ := ∑ j,w j
  let T : ℝ := ∑ j,w j*k j
  let p : J → ℝ := fun j => w j*k j/T
  let q : J → ℝ := fun j => w j/W
  have hW : 0<W := Finset.sum_pos (fun j _ => hw j) Finset.univ_nonempty
  have hT : 0<T := Finset.sum_pos (fun j _ => mul_pos (hw j) (hk j)) Finset.univ_nonempty
  have hp : ∀ j,0≤p j := fun j => (div_pos (mul_pos (hw j) (hk j)) hT).le
  have hq : ∀ j,0≤q j := fun j => (div_pos (hw j) hW).le
  have hps : ∑ j,p j=1 := by
    dsimp only [p]
    rw [←Finset.sum_div]
    exact div_self (ne_of_gt hT)
  have hqs : ∑ j,q j=1 := by
    dsimp only [q]
    rw [←Finset.sum_div]
    exact div_self (ne_of_gt hW)
  have hcross : ∀ i j,p i*q j≤(26/5:ℝ)^2*q i*p j := by
    intro i j
    calc
      _ = (w i*w j*k i)/(T*W) := by
        dsimp only [p,q]
        field_simp [ne_of_gt hT,ne_of_gt hW]
        <;> ring
      _ ≤ (w i*w j*((26/5:ℝ)^2*k j))/(T*W) :=
        div_le_div_of_nonneg_right
          (mul_le_mul_of_nonneg_left (hspread i j) (mul_nonneg (hw i).le (hw j).le))
          (mul_nonneg hT.le hW.le)
      _ = _ := by
        dsimp only [p,q]
        field_simp [ne_of_gt hT,ne_of_gt hW]
        <;> ring
  obtain ⟨j0,_,hj0⟩ := Finset.exists_min_image (Finset.univ : Finset J) k Finset.univ_nonempty
  let lo := logistic (k j0) z
  let hi := logistic ((26/5:ℝ)^2*k j0) z
  have hv : ∀ j,lo≤logistic (k j) z ∧ logistic (k j) z≤hi := by
    intro j
    exact ⟨logistic_monotone (hk j0) hz (hj0 j (Finset.mem_univ j)),
      logistic_monotone (hk j) hz (hspread j j0)⟩
  have hbound := BDRS.SharpStochastic.probability_difference_bound hp hq hps hqs
    (show (1:ℝ)≤26/5 by norm_num) hcross hv
  have hwidth : hi-lo≤(21/31:ℝ) := logistic_width (hk j0) hz
  have hnorm : BDRS.SharpStochastic.sharpRate (26/5:ℝ)=(21/31:ℝ) := by
    norm_num [BDRS.SharpStochastic.sharpRate]
  rw [hnorm] at hbound
  have hscale := mul_le_mul_of_nonneg_left hwidth (show (0:ℝ)≤21/31 by norm_num)
  have hid1 : (∑ j,p j*logistic (k j) z)=
      (∑ j,w j*k j*logistic (k j) z)/T := by
    rw [Finset.sum_div]
    apply Finset.sum_congr rfl
    intro j _
    dsimp only [p]
    ring
  have hid2 : (∑ j,q j*logistic (k j) z)=
      (∑ j,w j*logistic (k j) z)/W := by
    rw [Finset.sum_div]
    apply Finset.sum_congr rfl
    intro j _
    dsimp only [q]
    ring
  rw [hid1,hid2] at hbound
  exact hbound.trans (by nlinarith [hscale])

#print axioms tilted_logistic_upper
end
end BDRS.TwoRow.Quadratic
