import WeightedParameters
import GramMoments
import Mathlib.Analysis.Convex.Jensen
import Mathlib.Analysis.Convex.SpecificFunctions.Basic
import Mathlib.Analysis.Real.Sqrt

namespace BDRS.WeightedDiagonalDominant
open scoped BigOperators
noncomputable section
set_option maxHeartbeats 0
set_option linter.unusedSectionVars false
variable {I : Type*} [Fintype I] [Nonempty I] [DecidableEq I]

lemma weighted_cauchy {w k : I → ℝ} (hw : ∀ i,0≤w i) :
    (∑ i,w i*k i)^2≤(∑ i,w i)*(∑ i,w i*(k i)^2) := by
  have h:=BDRS.ConditionalMoments.minor_nonneg (w:=w) (k:=k) hw
  simp only [BDRS.ConditionalMoments.minor,BDRS.ConditionalMoments.moment,
    zero_add,pow_zero,pow_one,mul_one] at h
  linarith

lemma variance_pairs {c : I → ℝ} (hc : ∑ i,c i=1) (f : I → ℝ) :
    mean c (fun i=>(f i)^2)-(mean c f)^2=
      (1/2:ℝ)*∑ i,∑ j,c i*c j*(f i-f j)^2 := by
  have hsum : (∑ i,∑ j,c i*c j*(f i-f j)^2)=
      2*mean c (fun i=>(f i)^2)-2*(mean c f)^2 := by
    calc
      _ = ∑ i,∑ j,((c i*(f i)^2)*c j+c i*(c j*(f j)^2)-2*(c i*f i)*(c j*f j)) := by
        apply Finset.sum_congr rfl
        intro i _
        apply Finset.sum_congr rfl
        intro j _
        ring
      _ = _ := by
        simp only [Finset.sum_sub_distrib,Finset.sum_add_distrib,←Finset.mul_sum,
          ←Finset.sum_mul,hc,mul_one,one_mul,mean]
        ring
  linarith

lemma sqrt_mean_sq_le {c z : I → ℝ} (hc : ∀ i,0<c i) (hcs : ∑ i,c i=1)
    (hz : ∀ i,0≤z i) (hs : mean c z=1) : (mean c (fun i=>Real.sqrt (z i)))^2≤1 := by
  have h:=weighted_cauchy (w:=c) (k:=fun i=>Real.sqrt (z i)) (fun i=>(hc i).le)
  have h2 : (∑ i,c i*(Real.sqrt (z i))^2)=mean c z := by
    apply Finset.sum_congr rfl
    intro i _
    rw [Real.sq_sqrt (hz i)]
  rw [hcs,h2,hs,one_mul] at h
  exact h

lemma cauchy_sqrt_div {c p z : I → ℝ} (hc : ∀ i,0<c i)
    (hp : ∀ i,0<p i) (hz : ∀ i,0≤z i) (hps : mean c p=1) :
    (mean c (fun i=>Real.sqrt (z i)))^2≤mean c (fun i=>z i/p i) := by
  have h:=weighted_cauchy (w:=fun i=>c i*p i) (k:=fun i=>Real.sqrt (z i)/p i)
    (fun i=>(mul_pos (hc i) (hp i)).le)
  have h0 : (∑ i,c i*p i)=1 := hps
  have h1 : (∑ i,c i*p i*(Real.sqrt (z i)/p i))=mean c (fun i=>Real.sqrt (z i)) := by
    apply Finset.sum_congr rfl
    intro i _
    field_simp [ne_of_gt (hp i)]
  have h2 : (∑ i,c i*p i*(Real.sqrt (z i)/p i)^2)=mean c (fun i=>z i/p i) := by
    apply Finset.sum_congr rfl
    intro i _
    rw [div_pow,Real.sq_sqrt (hz i)]
    field_simp [ne_of_gt (hp i)]
  rw [h0,h1,h2,one_mul] at h
  exact h

lemma cauchy_ratio_product {c p z : I → ℝ} (hc : ∀ i,0<c i)
    (hp : ∀ i,0<p i) (hz : ∀ i,0≤z i) (hzs : mean c z=1) :
    1≤mean c (fun i=>z i/p i)*mean c (fun i=>z i*p i) := by
  have h:=weighted_cauchy (w:=fun i=>c i*z i*p i) (k:=fun i=>1/p i)
    (fun i=>mul_nonneg (mul_nonneg (hc i).le (hz i)) (hp i).le)
  have h1 : (∑ i,c i*z i*p i*(1/p i))=1 := by
    calc
      _ = mean c z := by
        apply Finset.sum_congr rfl
        intro i _
        field_simp [ne_of_gt (hp i)]
      _ = 1 := hzs
  have h2 : (∑ i,c i*z i*p i*(1/p i)^2)=mean c (fun i=>z i/p i) := by
    apply Finset.sum_congr rfl
    intro i _
    field_simp [ne_of_gt (hp i)]
  have h0 : (∑ i,c i*z i*p i)=mean c (fun i=>z i*p i) := by
    apply Finset.sum_congr rfl
    intro i _
    ring
  rw [h0,h1,h2] at h
  nlinarith

lemma log_mean_le {c y : I → ℝ} (hc : ∀ i,0<c i) (hcs : ∑ i,c i=1)
    (hy : ∀ i,0<y i) : mean c (fun i=>Real.log (y i))≤Real.log (mean c y) := by
  have h:=strictConcaveOn_log_Ioi.concaveOn.le_map_sum
    (t:=Finset.univ) (w:=c) (p:=y) (fun i _=>(hc i).le) hcs (fun i _=>hy i)
  simpa only [smul_eq_mul,mean] using h

lemma log_mean_eq_constant {c y : I → ℝ} (hc : ∀ i,0<c i) (hcs : ∑ i,c i=1)
    (hy : ∀ i,0<y i) (he : mean c (fun i=>Real.log (y i))=Real.log (mean c y)) :
    ∀ i j,y i=y j := by
  have h:=strictConcaveOn_log_Ioi.map_sum_eq_iff_of_pos
    (t:=Finset.univ) (w:=c) (p:=y) (fun i _=>hc i) hcs (fun i _=>hy i)
  have hh : Real.log (∑ i,c i • y i)=∑ i,c i • Real.log (y i) := by
    simpa only [smul_eq_mul,mean] using he.symm
  exact fun i j=>(h.1 hh) (Finset.mem_univ i) (Finset.mem_univ j)

#print axioms cauchy_sqrt_div
#print axioms cauchy_ratio_product
#print axioms log_mean_eq_constant
end
end BDRS.WeightedDiagonalDominant
