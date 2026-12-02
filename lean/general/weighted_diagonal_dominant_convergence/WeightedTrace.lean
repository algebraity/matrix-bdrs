import WeightedHistory
import WeightedFiniteLoss
import WeightedStorageLower
import Mathlib.Topology.Order.MonotoneConvergence

namespace BDRS.WeightedDiagonalDominant
open BDRS.Cycle BDRS.ProjectiveReduction Filter
open scoped BigOperators Topology
noncomputable section
set_option maxHeartbeats 0
set_option linter.unusedSectionVars false
variable {I : Type*} [Fintype I] [Nonempty I] [DecidableEq I]

lemma finiteTraceB_product {c p z : I → ℝ} {b : ℝ}
    (hcs : ∑ i,c i=1) (hps : mean c p=1) (hzs : mean c z=1) :
    mean c (fun i=>(1+b*z i)*(1+b*p i))=finiteTraceB c b p z := by
  calc
    _ = mean c (fun i=>(1+b*z i)+(b*p i+b^2*(z i*p i))) :=by
      apply mean_congr
      intro i
      ring
    _ = _ :=by
      simp only [mean_add,mean_const_mul,mean_one hcs,hps,hzs]
      unfold finiteTraceB
      ring

lemma history_old_trace {c : I → ℝ} {b C : ℝ} {Q : ℕ → I → ℝ}
    (hc : ∀ i,0<c i) (hb : 0≤b) (hC : 0<C) (hQ : ∀ n i,0<Q n i)
    (hrec : ∀ n i,sinkhorn (kernel c b) (fun i=>C*c i) (fun i=>C*c i) (extrap Q n) i=Q (n+2) i)
    (n : ℕ) : historyA c b Q n=historyW c b Q n*mean c (extrap Q (n+1))*
      finiteTraceA c b (historyP c b Q n) (historyZ c Q n) := by
  let W:=historyW c b Q n
  let Z:=mean c (extrap Q (n+1))
  let p:=historyP c b Q n
  let z:=historyZ c Q n
  have hW : 0<W:=historyW_pos hc hb hQ n
  have hZ : 0<Z:=mean_pos hc (bare_pos hQ (n+1))
  calc
    historyA c b Q n=mean c (fun i=>historyR Q n i*(b+1/p i)) :=
      historyA_as_ratio hc hb hC hQ hrec n
    _ = mean c (fun i=>W*Z*(z i*(1+b*p i)^2/p i)) :=by
      apply mean_congr
      intro i
      have hp : 0<p i:=historyP_pos hc hb hQ n i
      have hm : 0<1+b*p i:=by nlinarith [mul_nonneg hb hp.le]
      have hout : Q (n+2) i=1/(W*(1+b*p i)):=history_produced hc hb hC hQ hrec n i
      change (Q (n+2) i/Q (n+1) i)*(b+1/p i)=
        W*Z*(((Q (n+2) i)^2/Q (n+1) i/Z)*(1+b*p i)^2/p i)
      rw [hout]
      field_simp [ne_of_gt hW,ne_of_gt hZ,ne_of_gt hp,ne_of_gt hm,ne_of_gt (hQ (n+1) i)]
      <;> ring
    _ = W*Z*finiteTraceA c b p z :=mean_const_mul c (W*Z) _

lemma history_next_trace {c : I → ℝ} {b C : ℝ} {Q : ℕ → I → ℝ}
    (hc : ∀ i,0<c i) (hcs : ∑ i,c i=1) (hb : 0≤b) (hC : 0<C)
    (hQ : ∀ n i,0<Q n i)
    (hrec : ∀ n i,sinkhorn (kernel c b) (fun i=>C*c i) (fun i=>C*c i) (extrap Q n) i=Q (n+2) i)
    (n : ℕ) : historyA c b Q (n+1)=historyW c b Q n*mean c (extrap Q (n+1))*
      finiteTraceB c b (historyP c b Q n) (historyZ c Q n) := by
  let W:=historyW c b Q n
  let Z:=mean c (extrap Q (n+1))
  let p:=historyP c b Q n
  let z:=historyZ c Q n
  have hW : 0<W:=historyW_pos hc hb hQ n
  have hZ : 0<Z:=mean_pos hc (bare_pos hQ (n+1))
  calc
    historyA c b Q (n+1)=mean c (fun i=>W*Z*((1+b*z i)*(1+b*p i))) :=by
      apply mean_congr
      intro i
      have hp : 0<p i:=historyP_pos hc hb hQ n i
      have hm : 0<1+b*p i:=by nlinarith [mul_nonneg hb hp.le]
      have hout : Q (n+2) i=1/(W*(1+b*p i)):=history_produced hc hb hC hQ hrec n i
      change rowDen (kernel c b) (extrap Q (n+1)) i/Q (n+2) i=
        W*Z*((1+b*(extrap Q (n+1) i/Z))*(1+b*p i))
      rw [kernel_rowDen,hout]
      change (Z+b*extrap Q (n+1) i)/(1/(W*(1+b*p i)))=_
      field_simp [ne_of_gt hW,ne_of_gt hZ,ne_of_gt hm]
      <;> ring
    _ = W*Z*mean c (fun i=>(1+b*z i)*(1+b*p i)):=mean_const_mul c (W*Z) _
    _ = W*Z*finiteTraceB c b p z:=by
      rw [finiteTraceB_product hcs (historyP_mean hc hb hQ n) (historyZ_mean hc hQ n)]

lemma history_log_ratio_difference {c : I → ℝ} {b C : ℝ} {Q : ℕ → I → ℝ}
    (hc : ∀ i,0<c i) (hb : 0≤b) (hC : 0<C) (hQ : ∀ n i,0<Q n i)
    (hrec : ∀ n i,sinkhorn (kernel c b) (fun i=>C*c i) (fun i=>C*c i) (extrap Q n) i=Q (n+2) i)
    (n : ℕ) : mean c (fun i=>Real.log (historyR Q (n+1) i))-
      mean c (fun i=>Real.log (historyR Q n i))=
      -mean c (fun i=>Real.log (responseRatio c b (historyZ c Q n) i)) := by
  rw [←mean_sub]
  calc
    _ = mean c (fun i=> -Real.log (responseRatio c b (historyZ c Q n) i)) :=by
      apply mean_congr
      intro i
      have h:=congrArg Real.log (history_next_ratio hc hb hC hQ hrec n i)
      rw [Real.log_div (ne_of_gt (historyR_pos hQ (n+1) i)) (ne_of_gt (historyR_pos hQ n i)),
        Real.log_div (by norm_num : (1:ℝ)≠0) (ne_of_gt (responseRatio_pos hc hb (historyZ_pos hc hQ n) i)),
        Real.log_one,zero_sub] at h
      exact h
    _ = _ :=by simpa only [neg_one_mul] using mean_const_mul c (-1) (fun i=>Real.log (responseRatio c b (historyZ c Q n) i))

theorem historyGamma_drift {c : I → ℝ} {b C : ℝ} {Q : ℕ → I → ℝ}
    (hc : ∀ i,0<c i) (hcs : ∑ i,c i=1) (hb : 0≤b) (hC : 0<C)
    (hQ : ∀ n i,0<Q n i)
    (hrec : ∀ n i,sinkhorn (kernel c b) (fun i=>C*c i) (fun i=>C*c i) (extrap Q n) i=Q (n+2) i)
    (n : ℕ) : historyGamma c b Q (n+1)-historyGamma c b Q n=
      -finiteLoss c b (historyP c b Q n) (historyZ c Q n) := by
  have hWZ:=mul_pos (historyW_pos hc hb hQ n) (mean_pos hc (bare_pos hQ (n+1)))
  have hA:=finiteTraceA_pos hc hb (historyP_pos hc hb hQ n) (historyZ_pos hc hQ n)
  have hB:=finiteTraceB_pos hc hb (historyP_pos hc hb hQ n) (historyZ_pos hc hQ n)
  have hlogs:=history_log_ratio_difference hc hb hC hQ hrec n
  unfold historyGamma finiteLoss
  rw [history_next_trace hc hcs hb hC hQ hrec n,history_old_trace hc hb hC hQ hrec n,
    Real.log_mul (ne_of_gt hWZ) (ne_of_gt hB),Real.log_mul (ne_of_gt hWZ) (ne_of_gt hA),
    Real.log_div (ne_of_gt hA) (ne_of_gt hB)]
  linarith

theorem historyGamma_lower {c : I → ℝ} {b C : ℝ} {Q : ℕ → I → ℝ}
    (hc : ∀ i,0<c i) (hcs : ∑ i,c i=1) (hb : 0≤b) (hC : 0<C)
    (hQ : ∀ n i,0<Q n i)
    (hrec : ∀ n i,sinkhorn (kernel c b) (fun i=>C*c i) (fun i=>C*c i) (extrap Q n) i=Q (n+2) i)
    (n : ℕ) : Real.log (1+b)≤historyGamma c b Q n := by
  have h:=storage_lower hc hcs hb (historyP_pos hc hb hQ n) (historyP_mean hc hb hQ n) (historyR_pos hQ n)
  simpa only [historyGamma,historyA_as_ratio hc hb hC hQ hrec n] using h

theorem history_loss_tendsto_zero {c : I → ℝ} {b C : ℝ} {Q : ℕ → I → ℝ}
    (hc : ∀ i,0<c i) (hcs : ∑ i,c i=1) (hb : 0≤b) (hC : 0<C)
    (hQ : ∀ n i,0<Q n i)
    (hrec : ∀ n i,sinkhorn (kernel c b) (fun i=>C*c i) (fun i=>C*c i) (extrap Q n) i=Q (n+2) i) :
    Tendsto (fun n=>finiteLoss c b (historyP c b Q n) (historyZ c Q n)) atTop (𝓝 0) := by
  have hanti : Antitone (historyGamma c b Q) :=by
    apply antitone_nat_of_succ_le
    intro n
    have hd:=historyGamma_drift hc hcs hb hC hQ hrec n
    have hn:=finiteLoss_nonneg hc hcs hb (historyP_pos hc hb hQ n) (historyZ_pos hc hQ n)
      (historyP_mean hc hb hQ n) (historyZ_mean hc hQ n)
    linarith
  have hbdd : BddBelow (Set.range (historyGamma c b Q)) :=by
    refine ⟨Real.log (1+b),?_⟩
    rintro _ ⟨n,rfl⟩
    exact historyGamma_lower hc hcs hb hC hQ hrec n
  have hl:=tendsto_atTop_ciInf hanti hbdd
  have hshift:=hl.comp (tendsto_add_atTop_nat 1)
  have hdiff:=hl.sub hshift
  convert hdiff using 1
  · funext n
    have h:=historyGamma_drift hc hcs hb hC hQ hrec n
    change finiteLoss c b (historyP c b Q n) (historyZ c Q n)=historyGamma c b Q n-historyGamma c b Q (n+1)
    linarith
  · simp

#print axioms historyGamma_drift
#print axioms historyGamma_lower
#print axioms history_loss_tendsto_zero
end
end BDRS.WeightedDiagonalDominant
