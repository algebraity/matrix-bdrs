import WeightedFiniteLoss
import Mathlib.Topology.Compactness.Compact
import Mathlib.Topology.Order.Compact

namespace BDRS.WeightedDiagonalDominant
open Filter
open scoped BigOperators Topology
noncomputable section
set_option maxHeartbeats 0
set_option linter.unusedSectionVars false
variable {I : Type*} [Fintype I] [Nonempty I] [DecidableEq I]

lemma continuous_mean (c : I → ℝ) : Continuous (mean c) := by
  unfold mean
  fun_prop

lemma reciprocalMean_continuousAt {c z : I → ℝ} {b : ℝ}
    (hb : 0≤b) (hz : ∀ i,0<z i) : ContinuousAt (reciprocalMean c b) z := by
  have hden (i : I) : 1+b*z i≠0 :=ne_of_gt (by nlinarith [mul_nonneg hb (hz i).le] : 0<1+b*z i)
  have hcoord (i : I) : ContinuousAt (fun y : I → ℝ=>y i) z :=(continuous_apply i).continuousAt
  have hfrac (i : I) : ContinuousAt (fun y : I → ℝ=>1/(1+b*y i)) z :=
    continuousAt_const.div (continuousAt_const.add ((hcoord i).const_mul b)) (hden i)
  unfold reciprocalMean mean
  exact tendsto_finsetSum _ (fun i _=>(hfrac i).const_mul (c i))

lemma responseRatio_continuousAt {c z : I → ℝ} {b : ℝ}
    (hb : 0≤b) (hz : ∀ i,0<z i) (i : I) :
    ContinuousAt (fun y : I → ℝ=>responseRatio c b y i) z := by
  have hcoord : ContinuousAt (fun y : I → ℝ=>y i) z :=(continuous_apply i).continuousAt
  have hden : 1+b*z i≠0 :=ne_of_gt (by nlinarith [mul_nonneg hb (hz i).le] : 0<1+b*z i)
  have hfrac : ContinuousAt (fun y : I → ℝ=>b/(1+b*y i)) z :=
    continuousAt_const.div (continuousAt_const.add (hcoord.const_mul b)) hden
  exact hcoord.mul ((reciprocalMean_continuousAt hb hz).add hfrac)

lemma finiteTraceA_continuousAt {c p z : I → ℝ} {b : ℝ} (hp : ∀ i,0<p i) :
    ContinuousAt (fun x : (I → ℝ)×(I → ℝ)=>finiteTraceA c b x.1 x.2) (p,z) := by
  unfold finiteTraceA mean
  fun_prop (disch := exact ne_of_gt (hp _))

lemma finiteTraceB_continuous (c : I → ℝ) (b : ℝ) :
    Continuous (fun x : (I → ℝ)×(I → ℝ)=>finiteTraceB c b x.1 x.2) := by
  unfold finiteTraceB mean
  fun_prop

theorem finiteLoss_continuousAt {c p z : I → ℝ} {b : ℝ}
    (hc : ∀ i,0<c i) (hb : 0≤b) (hp : ∀ i,0<p i) (hz : ∀ i,0<z i) :
    ContinuousAt (fun x : (I → ℝ)×(I → ℝ)=>finiteLoss c b x.1 x.2) (p,z) := by
  have hA:=finiteTraceA_continuousAt (c:=c) (b:=b) (z:=z) hp
  have hB:=(finiteTraceB_continuous c b).continuousAt (x:=(p,z))
  have hAn:=finiteTraceA_pos hc hb hp hz
  have hBn:=finiteTraceB_pos hc hb hp hz
  have hR (i : I) : ContinuousAt
      (fun x : (I → ℝ)×(I → ℝ)=>responseRatio c b x.2 i) (p,z) := by
    exact ContinuousAt.comp (f:=Prod.snd) (x:=(p,z))
      (responseRatio_continuousAt (c:=c) (z:=z) hb hz i) continuous_snd.continuousAt
  have hlog (i : I) : ContinuousAt
      (fun x : (I → ℝ)×(I → ℝ)=>Real.log (responseRatio c b x.2 i)) (p,z) :=
    ContinuousAt.comp (f:=fun x : (I → ℝ)×(I → ℝ)=>responseRatio c b x.2 i) (x:=(p,z))
      (Real.continuousAt_log (ne_of_gt (responseRatio_pos hc hb hz i))) (hR i)
  have hmean : ContinuousAt
      (fun x : (I → ℝ)×(I → ℝ)=>mean c (fun i=>Real.log (responseRatio c b x.2 i))) (p,z) := by
    unfold mean
    exact tendsto_finsetSum _ (fun i _=>(hlog i).const_mul (c i))
  have hq : ContinuousAt
      (fun x : (I → ℝ)×(I → ℝ)=>Real.log (finiteTraceA c b x.1 x.2/finiteTraceB c b x.1 x.2)) (p,z) :=
    ContinuousAt.comp (f:=fun x : (I → ℝ)×(I → ℝ)=>finiteTraceA c b x.1 x.2/finiteTraceB c b x.1 x.2)
      (x:=(p,z)) (Real.continuousAt_log (ne_of_gt (div_pos hAn hBn))) (hA.div hB (ne_of_gt hBn))
  exact hq.sub hmean

#print axioms finiteLoss_continuousAt
end
end BDRS.WeightedDiagonalDominant
