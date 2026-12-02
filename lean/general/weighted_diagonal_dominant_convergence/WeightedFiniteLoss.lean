import WeightedFiniteTrace
import WeightedSqrtResponse

namespace BDRS.WeightedDiagonalDominant
open scoped BigOperators
noncomputable section
set_option maxHeartbeats 0
set_option linter.unusedSectionVars false
variable {I : Type*} [Fintype I] [Nonempty I] [DecidableEq I]

lemma sqrtResponse_value {c z : I → ℝ} {b : ℝ} (hz : ∀ i,0<z i) (i : I) :
    sqrtResponse b (reciprocalMean c b z) (Real.sqrt (z i))=
      Real.sqrt (responseRatio c b z i) := by
  simp only [sqrtResponse,Real.sq_sqrt (hz i).le]
  rw [←Real.sqrt_mul (hz i).le]
  rfl

lemma rootDefect_pairs {c z : I → ℝ} (hcs : ∑ i,c i=1)
    (hz : ∀ i,0<z i) (hs : mean c z=1) :
    rootDefect c z=(1/2:ℝ)*∑ i,∑ j,c i*c j*(Real.sqrt (z i)-Real.sqrt (z j))^2 := by
  have h:=variance_pairs hcs (fun i=>Real.sqrt (z i))
  have hh : mean c (fun i=>(Real.sqrt (z i))^2)=1 := by
    calc
      _ = mean c z :=mean_congr fun i=>Real.sq_sqrt (hz i).le
      _ = 1 := hs
  rw [hh] at h
  exact h

lemma response_rootDefect_bound {c z : I → ℝ} {b : ℝ}
    (hc : ∀ i,0<c i) (hcs : ∑ i,c i=1) (hb : 0≤b)
    (hz : ∀ i,0<z i) (hs : mean c z=1) :
    rootDefect c z/(1+b)^2≤rootDefect c (responseRatio c b z) := by
  have hV:=reciprocalMean_lower hc hcs hb hz hs
  have hgap (i j : I) : (Real.sqrt (z i)-Real.sqrt (z j))^2/(1+b)^2≤
      (Real.sqrt (responseRatio c b z i)-Real.sqrt (responseRatio c b z j))^2 := by
    have h:=sqrtResponse_sq_gap hb hV (Real.sqrt (z i)) (Real.sqrt (z j))
    simpa only [sqrtResponse_value hz] using h
  have hsum : (∑ i,∑ j,c i*c j*(Real.sqrt (z i)-Real.sqrt (z j))^2)/(1+b)^2≤
      ∑ i,∑ j,c i*c j*(Real.sqrt (responseRatio c b z i)-Real.sqrt (responseRatio c b z j))^2 := by
    calc
      _ = ∑ i,∑ j,c i*c j*((Real.sqrt (z i)-Real.sqrt (z j))^2/(1+b)^2) := by
        simp only [mul_div_assoc,Finset.sum_div]
      _ ≤ _ := by
        apply Finset.sum_le_sum
        intro i _
        apply Finset.sum_le_sum
        intro j _
        exact mul_le_mul_of_nonneg_left (hgap i j) (mul_nonneg (hc i).le (hc j).le)
  rw [rootDefect_pairs hcs hz hs,
    rootDefect_pairs hcs (responseRatio_pos hc hb hz) (responseRatio_mean hc hcs hb hz hs)]
  calc
    ((1/2:ℝ)*(∑ i,∑ j,c i*c j*(Real.sqrt (z i)-Real.sqrt (z j))^2))/(1+b)^2=
        (1/2:ℝ)*((∑ i,∑ j,c i*c j*(Real.sqrt (z i)-Real.sqrt (z j))^2)/(1+b)^2) := by ring
    _ ≤ _ :=mul_le_mul_of_nonneg_left hsum (by norm_num)

lemma mean_log_sqrt {c y : I → ℝ} (hy : ∀ i,0<y i) :
    mean c (fun i=>Real.log (y i))=2*mean c (fun i=>Real.log (Real.sqrt (y i))) := by
  calc
    _ = mean c (fun i=>2*Real.log (Real.sqrt (y i))) := by
      apply mean_congr
      intro i
      calc
        Real.log (y i)=Real.log ((Real.sqrt (y i))^2) :=by rw [Real.sq_sqrt (hy i).le]
        _ = _ := by rw [Real.log_pow]; norm_num
    _ = _ :=mean_const_mul c 2 _

lemma log_rootMean_bound {c y : I → ℝ} (hc : ∀ i,0<c i)
    (hcs : ∑ i,c i=1) (hy : ∀ i,0<y i) :
    mean c (fun i=>Real.log (y i))≤Real.log ((rootMean c y)^2) := by
  have h:=log_mean_le hc hcs (fun i=>Real.sqrt_pos.2 (hy i))
  change mean c (fun i=>Real.log (Real.sqrt (y i)))≤Real.log (rootMean c y) at h
  rw [Real.log_pow]
  norm_num
  linarith [mean_log_sqrt (c:=c) hy]

lemma finite_log_chain {c p z : I → ℝ} {b : ℝ}
    (hc : ∀ i,0<c i) (hcs : ∑ i,c i=1) (hb : 0≤b)
    (hp : ∀ i,0<p i) (hz : ∀ i,0<z i) (hps : mean c p=1) (hzs : mean c z=1) :
    (mean c (fun i=>Real.log (responseRatio c b z i))≤
      Real.log ((rootMean c (responseRatio c b z))^2)) ∧
    Real.log ((rootMean c (responseRatio c b z))^2)≤
      Real.log (finiteTraceA c b p z/finiteTraceB c b p z) := by
  refine ⟨log_rootMean_bound hc hcs (responseRatio_pos hc hb hz),?_⟩
  have hgap:=response_rootDefect_bound hc hcs hb hz hzs
  change rootDefect c z/(1+b)^2≤1-(rootMean c (responseRatio c b z))^2 at hgap
  have htrace:=finiteTrace_lower hc hcs hb hp hz hps hzs
  exact Real.log_le_log (sq_pos_of_pos (rootMean_pos hc (responseRatio_pos hc hb hz))) (by linarith)

theorem finiteLoss_nonneg {c p z : I → ℝ} {b : ℝ}
    (hc : ∀ i,0<c i) (hcs : ∑ i,c i=1) (hb : 0≤b)
    (hp : ∀ i,0<p i) (hz : ∀ i,0<z i) (hps : mean c p=1) (hzs : mean c z=1) :
    0≤finiteLoss c b p z := by
  have h:=finite_log_chain hc hcs hb hp hz hps hzs
  unfold finiteLoss
  linarith [h.1,h.2]

lemma density_constant_one {c y : I → ℝ} (hcs : ∑ i,c i=1)
    (hs : mean c y=1) (hconst : ∀ i j,y i=y j) : ∀ i,y i=1 := by
  let j : I:=Classical.choice inferInstance
  have hm : mean c y=y j := by
    calc
      mean c y=mean c (fun _=>y j) :=mean_congr fun i=>hconst i j
      _ = y j :=mean_const hcs _
  intro i
  rw [hconst i j]
  linarith

theorem finiteLoss_eq_zero_imp {c p z : I → ℝ} {b : ℝ}
    (hc : ∀ i,0<c i) (hcs : ∑ i,c i=1) (hb : 0≤b)
    (hp : ∀ i,0<p i) (hz : ∀ i,0<z i) (hps : mean c p=1) (hzs : mean c z=1)
    (he : finiteLoss c b p z=0) : p=(fun _=>1) ∧ z=(fun _=>1) := by
  have hr:=responseRatio_pos hc hb hz
  have hrs:=responseRatio_mean hc hcs hb hz hzs
  have hchain:=finite_log_chain hc hcs hb hp hz hps hzs
  have he' : Real.log (finiteTraceA c b p z/finiteTraceB c b p z)-
      mean c (fun i=>Real.log (responseRatio c b z i))=0 :=he
  have hj : mean c (fun i=>Real.log (Real.sqrt (responseRatio c b z i)))=
      Real.log (rootMean c (responseRatio c b z)) := by
    have hm:=mean_log_sqrt (c:=c) hr
    have hh : mean c (fun i=>Real.log (responseRatio c b z i))=
        Real.log ((rootMean c (responseRatio c b z))^2) :=by linarith [hchain.1,hchain.2]
    rw [Real.log_pow] at hh
    norm_num at hh
    linarith
  have hroots:=log_mean_eq_constant hc hcs (fun i=>Real.sqrt_pos.2 (hr i)) hj
  have hrconst (i j : I) : responseRatio c b z i=responseRatio c b z j := by
    calc
      _ = (Real.sqrt (responseRatio c b z i))^2 :=(Real.sq_sqrt (hr i).le).symm
      _ = (Real.sqrt (responseRatio c b z j))^2 :=by rw [hroots i j]
      _ = _ :=Real.sq_sqrt (hr j).le
  have hrone:=density_constant_one hcs hrs hrconst
  have hV:=reciprocalMean_lower hc hcs hb hz hzs
  have hzconst (i j : I) : z i=z j := by
    have hh : sqrtResponse b (reciprocalMean c b z) (Real.sqrt (z i))=
        sqrtResponse b (reciprocalMean c b z) (Real.sqrt (z j)) := by
      rw [sqrtResponse_value hz,sqrtResponse_value hz,hrone i,hrone j]
    have hsqrt:=(sqrtResponse_strictMono hb hV).injective hh
    calc
      z i=(Real.sqrt (z i))^2 :=(Real.sq_sqrt (hz i).le).symm
      _ = (Real.sqrt (z j))^2 :=by rw [hsqrt]
      _ = z j :=Real.sq_sqrt (hz j).le
  have hzone:=density_constant_one hcs hzs hzconst
  have hlogrho : mean c (fun i=>Real.log (responseRatio c b z i))=0 := by
    simp [hrone,mean]
  have hlog : Real.log (finiteTraceA c b p z/finiteTraceB c b p z)=0 :=by
    linarith
  have hratio : finiteTraceA c b p z/finiteTraceB c b p z=1 := by
    calc
      _ = Real.exp (Real.log (finiteTraceA c b p z/finiteTraceB c b p z)) :=
        (Real.exp_log (div_pos (finiteTraceA_pos hc hb hp hz) (finiteTraceB_pos hc hb hp hz))).symm
      _ = 1 :=by rw [hlog,Real.exp_zero]
  have hAB:= (div_eq_one_iff_eq (ne_of_gt (finiteTraceB_pos hc hb hp hz))).1 hratio
  rw [finiteTraceA_expand hp hzs] at hAB
  have ht : mean c (fun i=>z i/p i)=mean c (fun i=>1/p i) :=mean_congr fun i=>by rw [hzone i]
  rw [ht] at hAB
  dsimp [finiteTraceB] at hAB
  have hinv : mean c (fun i=>1/p i)=1 :=by linarith
  have hsquare : mean c (fun i=>(p i-1)^2/p i)=0 := by
    calc
      _ = mean c (fun i=>(p i-2)+1/p i) := by
        apply mean_congr
        intro i
        field_simp [ne_of_gt (hp i)]
        <;> ring
      _ = 0 :=by rw [mean_add,mean_sub,mean_const hcs,hps,hinv]; ring
  have hpone (i : I) : p i=1 := by
    have hi:=(mean_zero_iff hc (fun i=>div_nonneg (sq_nonneg _) (hp i).le)).1 hsquare i
    have hh : (p i-1)^2=0 :=(div_eq_zero_iff.1 hi).resolve_right (ne_of_gt (hp i))
    nlinarith [sq_nonneg (p i-1)]
  exact ⟨funext hpone,funext hzone⟩

lemma responseRatio_one {c : I → ℝ} {b : ℝ} (hcs : ∑ i,c i=1) (hb : 0≤b) (i : I) :
    responseRatio c b (fun _=>1) i=1 := by
  have hS : (1+b)≠0:=ne_of_gt (by linarith : 0<1+b)
  simp only [responseRatio,reciprocalMean,mul_one,mean_const hcs]
  field_simp [hS]

theorem finiteLoss_one {c : I → ℝ} {b : ℝ} (hcs : ∑ i,c i=1) (hb : 0≤b) :
    finiteLoss c b (fun _=>1) (fun _=>1)=0 := by
  have hS : (1+b)^2≠0:=ne_of_gt (sq_pos_of_pos (by linarith : 0<1+b))
  have hA : finiteTraceA c b (fun _=>1) (fun _=>1)=(1+b)^2 := by
    simp [finiteTraceA,mean_const hcs]
  have hB : finiteTraceB c b (fun _=>1) (fun _=>1)=(1+b)^2 := by
    simp only [finiteTraceB,mul_one,mean_one hcs]
    ring
  simp [finiteLoss,hA,hB,hS,responseRatio_one hcs hb,mean]

theorem finiteLoss_eq_zero_iff {c p z : I → ℝ} {b : ℝ}
    (hc : ∀ i,0<c i) (hcs : ∑ i,c i=1) (hb : 0≤b)
    (hp : ∀ i,0<p i) (hz : ∀ i,0<z i) (hps : mean c p=1) (hzs : mean c z=1) :
    finiteLoss c b p z=0 ↔ p=(fun _=>1) ∧ z=(fun _=>1) := by
  refine ⟨finiteLoss_eq_zero_imp hc hcs hb hp hz hps hzs,?_⟩
  rintro ⟨rfl,rfl⟩
  exact finiteLoss_one hcs hb

#print axioms response_rootDefect_bound
#print axioms finiteLoss_nonneg
#print axioms finiteLoss_eq_zero_iff
end
end BDRS.WeightedDiagonalDominant
