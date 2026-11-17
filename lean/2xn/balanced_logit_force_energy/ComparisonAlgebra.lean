import LogComparison

namespace BDRS.BalancedForce
noncomputable section
set_option maxHeartbeats 0

def comparisonX (a R : ℝ) : ℝ := 1-a+a*R
def comparisonY (a R : ℝ) : ℝ := R+a*(R^2-1)/2
def comparisonZ (a R : ℝ) : ℝ := comparisonY a R/comparisonX a R
def comparisonA (a R : ℝ) : ℝ := a*(R+1)^2/(4*(1-a))

lemma comparisonX_bounds {a R : ℝ} (ha : 0<a) (ha1 : a<1) (hR : 1<R) :
    1<comparisonX a R ∧ comparisonX a R<R := by
  unfold comparisonX
  constructor
  · nlinarith [mul_pos ha (sub_pos.2 hR)]
  · nlinarith [mul_pos (sub_pos.2 ha1) (sub_pos.2 hR)]

lemma comparisonY_gt {a R : ℝ} (ha : 0<a) (hR : 1<R) : R<comparisonY a R := by
  unfold comparisonY
  have hp : 0<R^2-1 := by nlinarith
  nlinarith [mul_pos ha hp]

lemma comparisonA_pos {a R : ℝ} (ha : 0<a) (ha1 : a<1) (hR : 1<R) :
    0<comparisonA a R := by
  unfold comparisonA
  positivity

lemma comparisonZ_gaps {a R : ℝ} (ha : 0<a) (ha1 : a<1) (hR : 1<R) :
    R-comparisonZ a R=a*(R-1)^2/(2*comparisonX a R) ∧
    comparisonZ a R-zMin R=(1-a)*(R-1)^2/(2*R*comparisonX a R) := by
  have hR0 : R≠0 := ne_of_gt (by linarith)
  have hx : 1-a+a*R≠0 := ne_of_gt (by
    have hh:=(comparisonX_bounds ha ha1 hR).1
    change 1<1-a+a*R at hh
    linarith)
  constructor <;>simp only [comparisonZ,comparisonX,comparisonY,zMin] <;>
    field_simp [hR0,hx] <;>ring

lemma comparisonZ_bounds {a R : ℝ} (ha : 0<a) (ha1 : a<1) (hR : 1<R) :
    zMin R<comparisonZ a R ∧ comparisonZ a R<R := by
  have hx : 0<comparisonX a R := lt_trans zero_lt_one (comparisonX_bounds ha ha1 hR).1
  have hR0 : 0<R :=by linarith
  have hr : 0<R-1 :=by linarith
  obtain ⟨h1,h2⟩:=comparisonZ_gaps ha ha1 hR
  have hp1 : 0<R-comparisonZ a R := by rw [h1];positivity
  have hp2 : 0<comparisonZ a R-zMin R := by rw [h2];positivity
  exact ⟨by linarith,by linarith⟩

lemma comparison_cross_excess {a R : ℝ} (ha : 0<a) (ha1 : a<1) (hR : 1<R) :
    2*(tau R)^2*comparisonA a R-(R-comparisonZ a R)=
      a^2*R*(R-1)^2/(2*(1-a)*comparisonX a R) := by
  have hx : 1-a+a*R≠0 := ne_of_gt (by
    have hh:=(comparisonX_bounds ha ha1 hR).1
    change 1<1-a+a*R at hh
    linarith)
  have hp : R+1≠0 :=ne_of_gt (by linarith)
  unfold tau comparisonA comparisonZ comparisonX comparisonY
  field_simp [ne_of_gt (sub_pos.2 ha1),hx,hp]
  <;>ring

lemma comparison_A_log {a R : ℝ} (ha : 0<a) (ha1 : a<1) (hR : 1<R) :
    R-comparisonZ a R<comparisonA a R*Real.log (comparisonZ a R) := by
  have hz:=comparisonZ_bounds ha ha1 hR
  have hz0 : 0<zMin R :=lt_trans zero_lt_one (zMin_gt_one hR)
  have hlog : 2*(tau R)^2<Real.log (comparisonZ a R) :=
    (log_zMin_lower hR).trans (Real.log_lt_log hz0 hz.1)
  have haPos:=comparisonA_pos ha ha1 hR
  have hm:=mul_lt_mul_of_pos_left hlog haPos
  have hx : 0<comparisonX a R :=lt_trans zero_lt_one (comparisonX_bounds ha ha1 hR).1
  have hR0 : 0<R :=by linarith
  have hr : 0<R-1 :=by linarith
  have he : 0<2*(tau R)^2*comparisonA a R-(R-comparisonZ a R) := by
    rw [comparison_cross_excess ha ha1 hR]
    positivity
  nlinarith

lemma comparison_log_budget {a R : ℝ} (ha : 0<a) (ha1 : a<1) (hR : 1<R) :
    Real.log R<(1+comparisonA a R/comparisonZ a R)*Real.log (comparisonZ a R) := by
  let z:=comparisonZ a R
  have hz:=comparisonZ_bounds ha ha1 hR
  have hz0 : 0<z :=lt_trans (lt_trans zero_lt_one (zMin_gt_one hR)) hz.1
  have hR0 : 0<R :=by linarith
  have hdiv : 1<R/z := (one_lt_div hz0).2 hz.2
  have hlog:=Real.log_lt_sub_one_of_pos (div_pos hR0 hz0) (ne_of_gt hdiv)
  have hm:=mul_lt_mul_of_pos_left hlog hz0
  have hc : z*(R/z-1)=R-z :=by field_simp [ne_of_gt hz0] <;>ring
  rw [hc] at hm
  have haLog:=comparison_A_log ha ha1 hR
  have he : z*((1+comparisonA a R/z)*Real.log z-Real.log R)=
      comparisonA a R*Real.log z-z*Real.log (R/z) := by
    rw [Real.log_div (ne_of_gt hR0) (ne_of_gt hz0)]
    field_simp [ne_of_gt hz0]
    <;>ring
  have hp : 0<z*((1+comparisonA a R/z)*Real.log z-Real.log R) := by
    rw [he]
    change R-z<comparisonA a R*Real.log z at haLog
    linarith
  have hf:=pos_of_mul_pos_right hp hz0.le
  change Real.log R<(1+comparisonA a R/z)*Real.log z
  linarith

#print axioms comparisonZ_gaps
#print axioms comparison_cross_excess
#print axioms comparison_A_log
#print axioms comparison_log_budget
end
end BDRS.BalancedForce
