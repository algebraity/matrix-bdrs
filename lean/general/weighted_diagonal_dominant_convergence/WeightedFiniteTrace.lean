import WeightedResponse

namespace BDRS.WeightedDiagonalDominant
open scoped BigOperators
noncomputable section
set_option maxHeartbeats 0
set_option linter.unusedSectionVars false
variable {I : Type*} [Fintype I] [Nonempty I] [DecidableEq I]

def rootMean (c z : I → ℝ) : ℝ := mean c (fun i=>Real.sqrt (z i))
def rootDefect (c z : I → ℝ) : ℝ := 1-(rootMean c z)^2
def finiteTraceA (c : I → ℝ) (b : ℝ) (p z : I → ℝ) : ℝ :=
  mean c (fun i=>z i*(1+b*p i)^2/p i)
def finiteTraceB (c : I → ℝ) (b : ℝ) (p z : I → ℝ) : ℝ :=
  1+2*b+b^2*mean c (fun i=>z i*p i)
def finiteLoss (c : I → ℝ) (b : ℝ) (p z : I → ℝ) : ℝ :=
  Real.log (finiteTraceA c b p z/finiteTraceB c b p z)-
    mean c (fun i=>Real.log (responseRatio c b z i))

lemma rootMean_pos {c z : I → ℝ} (hc : ∀ i,0<c i) (hz : ∀ i,0<z i) :
    0<rootMean c z := mean_pos hc (fun i=>Real.sqrt_pos.2 (hz i))
lemma rootDefect_nonneg {c z : I → ℝ} (hc : ∀ i,0<c i) (hcs : ∑ i,c i=1)
    (hz : ∀ i,0<z i) (hs : mean c z=1) : 0≤rootDefect c z := by
  have h:=sqrt_mean_sq_le hc hcs (fun i=>(hz i).le) hs
  dsimp [rootDefect,rootMean]
  linarith
lemma rootDefect_lt_one {c z : I → ℝ} (hc : ∀ i,0<c i) (hz : ∀ i,0<z i) :
    rootDefect c z<1 := by
  have h:=sq_pos_of_pos (rootMean_pos hc hz)
  dsimp [rootDefect]
  linarith

lemma finiteTraceA_expand {c p z : I → ℝ} {b : ℝ} (hp : ∀ i,0<p i)
    (hs : mean c z=1) : finiteTraceA c b p z=
      mean c (fun i=>z i/p i)+2*b+b^2*mean c (fun i=>z i*p i) := by
  calc
    finiteTraceA c b p z=
        mean c (fun i=>(z i/p i+2*b*z i)+b^2*(z i*p i)) := by
      apply mean_congr
      intro i
      field_simp [ne_of_gt (hp i)]
      <;> ring
    _ = _ := by
      rw [mean_add,mean_add,mean_const_mul,mean_const_mul,hs]
      ring

lemma finiteTraceB_pos {c p z : I → ℝ} {b : ℝ} (hc : ∀ i,0<c i)
    (hb : 0≤b) (hp : ∀ i,0<p i) (hz : ∀ i,0<z i) : 0<finiteTraceB c b p z := by
  have hq:=mean_pos hc (fun i=>mul_pos (hz i) (hp i))
  have hh:=mul_nonneg (sq_nonneg b) hq.le
  dsimp [finiteTraceB]
  linarith
lemma finiteTraceA_pos {c p z : I → ℝ} {b : ℝ} (hc : ∀ i,0<c i)
    (hb : 0≤b) (hp : ∀ i,0<p i) (hz : ∀ i,0<z i) : 0<finiteTraceA c b p z := by
  apply mean_pos hc
  intro i
  exact div_pos (mul_pos (hz i) (sq_pos_of_pos (by nlinarith [mul_nonneg hb (hp i).le]))) (hp i)

lemma finiteTrace_lower {c p z : I → ℝ} {b : ℝ} (hc : ∀ i,0<c i)
    (hcs : ∑ i,c i=1) (hb : 0≤b) (hp : ∀ i,0<p i) (hz : ∀ i,0<z i)
    (hps : mean c p=1) (hzs : mean c z=1) :
    1-rootDefect c z/(1+b)^2≤finiteTraceA c b p z/finiteTraceB c b p z := by
  let t:=mean c (fun i=>z i/p i)
  let q:=mean c (fun i=>z i*p i)
  have ht : 1-rootDefect c z≤t := by
    have h:=cauchy_sqrt_div hc hp (fun i=>(hz i).le) hps
    dsimp [rootDefect,rootMean,t]
    linarith
  have hprod : 1≤t*q:=cauchy_ratio_product hc hp (fun i=>(hz i).le) hzs
  have hq : 0<q:=mean_pos hc (fun i=>mul_pos (hz i) (hp i))
  have hB:=finiteTraceB_pos hc hb hp hz
  have hS : 0<(1+b)^2:=sq_pos_of_pos (by linarith)
  have hd:=rootDefect_nonneg hc hcs hz hzs
  have hA : finiteTraceA c b p z=finiteTraceB c b p z+(t-1) := by
    rw [finiteTraceA_expand hp hzs]
    dsimp [finiteTraceB,t]
    ring
  have hquot : finiteTraceA c b p z/finiteTraceB c b p z=
      1+(t-1)/finiteTraceB c b p z := by
    rw [hA]
    field_simp [ne_of_gt hB]
  by_cases ht1 : 1≤t
  · rw [hquot]
    have h1:=div_nonneg (sub_nonneg.2 ht1) hB.le
    have h2:=div_nonneg hd hS.le
    linarith
  · have ht1' : t<1:=lt_of_not_ge ht1
    have hq1 : 1≤q := by nlinarith
    have hBS : (1+b)^2≤finiteTraceB c b p z := by
      have hmul:=mul_nonneg (sq_nonneg b) (sub_nonneg.2 hq1)
      dsimp [finiteTraceB,q] at *
      nlinarith
    have hnegative : (t-1)/(1+b)^2≤(t-1)/finiteTraceB c b p z := by
      apply (div_le_div_iff₀ hS hB).2
      have hmul:=mul_nonpos_of_nonpos_of_nonneg (sub_nonpos.2 ht1'.le) (sub_nonneg.2 hBS)
      nlinarith
    have hbase : -rootDefect c z/(1+b)^2≤(t-1)/(1+b)^2 :=
      (div_le_div_iff_of_pos_right hS).2 (by linarith)
    simp only [neg_div] at hbase
    rw [hquot]
    linarith

lemma finiteTrace_lower_pos {c z : I → ℝ} {b : ℝ} (hc : ∀ i,0<c i)
    (hb : 0≤b) (hz : ∀ i,0<z i) : 0<1-rootDefect c z/(1+b)^2 := by
  have hd:=rootDefect_lt_one hc hz
  have hS : 0<(1+b)^2:=sq_pos_of_pos (by linarith)
  have hS1 : 1≤(1+b)^2 := by nlinarith
  apply sub_pos.2
  exact (div_lt_one hS).2 (by linarith)

#print axioms finiteTrace_lower
end
end BDRS.WeightedDiagonalDominant
