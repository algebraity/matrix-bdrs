import WeightedHistory
import WeightedContinuity

namespace BDRS.WeightedDiagonalDominant
open BDRS.Cycle BDRS.ProjectiveReduction
open scoped BigOperators Topology
noncomputable section
set_option maxHeartbeats 0
set_option linter.unusedSectionVars false
variable {I : Type*} [Fintype I] [Nonempty I] [DecidableEq I]

def densityBound (c : I → ℝ) : ℝ :=∑ i,1/c i
def coneBound (c : I → ℝ) (b : ℝ) : ℝ :=1+b*densityBound c
def tailLower (c : I → ℝ) (b : ℝ) : ℝ :=1/(coneBound c b)^3
def densityBox (c : I → ℝ) (b : ℝ) : Set (I → ℝ) :=
  Set.Icc (fun _=>tailLower c b) (fun _=>densityBound c) ∩ {y | mean c y=1}
def pairBox (c : I → ℝ) (b : ℝ) : Set ((I → ℝ)×(I → ℝ)) :=densityBox c b ×ˢ densityBox c b

lemma densityBound_pos {c : I → ℝ} (hc : ∀ i,0<c i) : 0<densityBound c :=
  Finset.sum_pos (fun i _=>one_div_pos.2 (hc i)) Finset.univ_nonempty
lemma coneBound_one_le {c : I → ℝ} {b : ℝ} (hc : ∀ i,0<c i) (hb : 0≤b) : 1≤coneBound c b := by
  unfold coneBound
  linarith [mul_nonneg hb (densityBound_pos hc).le]
lemma coneBound_pos {c : I → ℝ} {b : ℝ} (hc : ∀ i,0<c i) (hb : 0≤b) : 0<coneBound c b :=
  lt_of_lt_of_le (by norm_num) (coneBound_one_le hc hb)
lemma tailLower_pos {c : I → ℝ} {b : ℝ} (hc : ∀ i,0<c i) (hb : 0≤b) : 0<tailLower c b :=
  one_div_pos.2 (pow_pos (coneBound_pos hc hb) 3)

lemma density_le_bound {c y : I → ℝ} (hc : ∀ i,0<c i) (hy : ∀ i,0≤y i)
    (hs : mean c y=1) (i : I) : y i≤densityBound c := by
  exact (density_upper hc hy hs i).trans
    (Finset.single_le_sum (fun j _=>(one_div_pos.2 (hc j)).le) (Finset.mem_univ i))

lemma rowDen_mean_bounds {c x : I → ℝ} {b : ℝ}
    (hc : ∀ i,0<c i) (hb : 0≤b) (hx : ∀ i,0<x i) (i : I) :
    mean c x≤rowDen (kernel c b) x i ∧
    rowDen (kernel c b) x i≤mean c x*coneBound c b := by
  have hZ:=mean_pos hc hx
  have hy:=density_le_bound hc (fun i=>(density_pos hc hx i).le) (density_mean hc hx) i
  have hxi : x i≤mean c x*densityBound c :=by
    have hh:=(div_le_iff₀ hZ).1 hy
    nlinarith
  rw [kernel_rowDen]
  constructor
  · linarith [mul_nonneg hb (hx i).le]
  · have hh:=mul_le_mul_of_nonneg_left hxi hb
    unfold coneBound
    nlinarith

lemma rowReciprocal_bounds {c x : I → ℝ} {b : ℝ}
    (hc : ∀ i,0<c i) (hb : 0≤b) (hx : ∀ i,0<x i) (i : I) :
    1/(mean c x*coneBound c b)≤rowReciprocal c b x i ∧
    rowReciprocal c b x i≤1/mean c x := by
  have h:=rowDen_mean_bounds hc hb hx i
  exact ⟨one_div_le_one_div_of_le (rowDen_pos (kernel_pos hc hb) hx i) h.2,
    one_div_le_one_div_of_le (mean_pos hc hx) h.1⟩

lemma historyP_lower {c : I → ℝ} {b : ℝ} {Q : ℕ → I → ℝ}
    (hc : ∀ i,0<c i) (hcs : ∑ i,c i=1) (hb : 0≤b) (hQ : ∀ n i,0<Q n i)
    (n : ℕ) (i : I) : 1/coneBound c b≤historyP c b Q n i := by
  let x:=extrap Q n
  have hx:=bare_pos hQ n
  have hZ:=mean_pos hc hx
  have hB:=coneBound_pos hc hb
  have hW:=responseWeight_pos hc hb hx
  have ha:=(rowReciprocal_bounds hc hb hx i).1
  have hWu : responseWeight c b x≤1/mean c x :=by
    calc
      responseWeight c b x≤mean c (fun _=>1/mean c x) :=
        mean_mono (fun i=>(hc i).le) (fun j=>(rowReciprocal_bounds hc hb hx j).2)
      _ = _ :=mean_const hcs _
  have hdiv:=div_le_div_of_nonneg_right hWu hB.le
  have heq : (1/mean c x)/coneBound c b=1/(mean c x*coneBound c b) :=by ring
  rw [heq] at hdiv
  change 1/coneBound c b≤rowReciprocal c b x i/responseWeight c b x
  apply (le_div_iff₀ hW).2
  have h:=hdiv.trans ha
  simpa only [div_eq_mul_inv,one_mul,mul_comm] using h

lemma historyP_upper {c : I → ℝ} {b : ℝ} {Q : ℕ → I → ℝ}
    (hc : ∀ i,0<c i) (hb : 0≤b) (hQ : ∀ n i,0<Q n i) (n : ℕ) (i : I) :
    historyP c b Q n i≤densityBound c :=
  density_le_bound hc (fun i=>(historyP_pos hc hb hQ n i).le) (historyP_mean hc hb hQ n) i

lemma produced_ratio_upper {c : I → ℝ} {b C : ℝ} {Q : ℕ → I → ℝ}
    (hc : ∀ i,0<c i) (hb : 0≤b) (hC : 0<C) (hQ : ∀ n i,0<Q n i)
    (hrec : ∀ n i,sinkhorn (kernel c b) (fun i=>C*c i) (fun i=>C*c i) (extrap Q n) i=Q (n+2) i)
    (n : ℕ) (i j : I) : Q (n+2) i/Q (n+2) j≤coneBound c b := by
  have hp:=historyP_pos hc hb hQ n
  have hmi : 0<1+b*historyP c b Q n i:=by nlinarith [mul_nonneg hb (hp i).le]
  have hmj : 0<1+b*historyP c b Q n j:=by nlinarith [mul_nonneg hb (hp j).le]
  have hratio : Q (n+2) i/Q (n+2) j=
      (1+b*historyP c b Q n j)/(1+b*historyP c b Q n i) :=by
    rw [history_produced hc hb hC hQ hrec n i,history_produced hc hb hC hQ hrec n j]
    field_simp [ne_of_gt (historyW_pos hc hb hQ n),ne_of_gt hmi,ne_of_gt hmj]
  rw [hratio]
  apply (div_le_iff₀ hmi).2
  have hupper:=mul_le_mul_of_nonneg_left (historyP_upper hc hb hQ n j) hb
  have hbase : 0≤b*historyP c b Q n i:=mul_nonneg hb (hp i).le
  have hprod:=mul_nonneg (coneBound_pos hc hb).le hbase
  unfold coneBound at *
  nlinarith

lemma produced_bare_ratio_upper {c : I → ℝ} {b C : ℝ} {Q : ℕ → I → ℝ}
    (hc : ∀ i,0<c i) (hb : 0≤b) (hC : 0<C) (hQ : ∀ n i,0<Q n i)
    (hrec : ∀ n i,sinkhorn (kernel c b) (fun i=>C*c i) (fun i=>C*c i) (extrap Q n) i=Q (n+2) i)
    (n : ℕ) (i j : I) : extrap Q (n+2) i/extrap Q (n+2) j≤(coneBound c b)^3 := by
  have h1:=produced_ratio_upper hc hb hC hQ hrec (n+1) i j
  have h2:=produced_ratio_upper hc hb hC hQ hrec n j i
  have hr1 : 0≤Q (n+3) i/Q (n+3) j:= (div_pos (hQ (n+3) i) (hQ (n+3) j)).le
  have hr2 : 0≤Q (n+2) j/Q (n+2) i:= (div_pos (hQ (n+2) j) (hQ (n+2) i)).le
  have hs : (Q (n+3) i/Q (n+3) j)^2≤(coneBound c b)^2 :=
    (sq_le_sq₀ hr1 (coneBound_pos hc hb).le).2 h1
  have hm:=mul_le_mul hs h2 hr2 (sq_nonneg (coneBound c b))
  have heq : extrap Q (n+2) i/extrap Q (n+2) j=
      (Q (n+3) i/Q (n+3) j)^2*(Q (n+2) j/Q (n+2) i) :=by
    unfold extrap
    have hn : n+2+1=n+3:=by omega
    rw [hn]
    field_simp [ne_of_gt (hQ (n+3) j),ne_of_gt (hQ (n+2) i),ne_of_gt (hQ (n+2) j)]
  rw [heq]
  nlinarith [hm]

lemma density_lower_of_ratios {c x : I → ℝ} {R : ℝ}
    (hc : ∀ i,0<c i) (hcs : ∑ i,c i=1) (hx : ∀ i,0<x i) (hR : 0<R)
    (hratio : ∀ i j,x i/x j≤R) (i : I) : 1/R≤density c x i := by
  have hm : mean c x≤R*x i :=by
    calc
      mean c x≤mean c (fun _=>R*x i) :=
        mean_mono (fun j=>(hc j).le) (fun j=>(div_le_iff₀ (hx i)).1 (hratio j i))
      _ = _ :=mean_const hcs _
  exact (div_le_div_iff₀ hR (mean_pos hc hx)).2 (by nlinarith)

lemma historyZ_lower_tail {c : I → ℝ} {b C : ℝ} {Q : ℕ → I → ℝ}
    (hc : ∀ i,0<c i) (hcs : ∑ i,c i=1) (hb : 0≤b) (hC : 0<C)
    (hQ : ∀ n i,0<Q n i)
    (hrec : ∀ n i,sinkhorn (kernel c b) (fun i=>C*c i) (fun i=>C*c i) (extrap Q n) i=Q (n+2) i)
    (n : ℕ) (i : I) : tailLower c b≤historyZ c Q (n+1) i :=
  density_lower_of_ratios hc hcs (bare_pos hQ (n+2)) (pow_pos (coneBound_pos hc hb) 3)
    (produced_bare_ratio_upper hc hb hC hQ hrec n) i

lemma tailLower_le_inverse {c : I → ℝ} {b : ℝ} (hc : ∀ i,0<c i) (hb : 0≤b) :
    tailLower c b≤1/coneBound c b := by
  have hB:=coneBound_pos hc hb
  have hB1:=coneBound_one_le hc hb
  have hh:=mul_nonneg (sub_nonneg.2 hB1) (mul_nonneg hB.le (by linarith : 0≤coneBound c b+1))
  apply one_div_le_one_div_of_le hB
  nlinarith

lemma densityBox_compact (c : I → ℝ) (b : ℝ) : IsCompact (densityBox c b) :=
  isCompact_Icc.inter_right (isClosed_eq (continuous_mean c) continuous_const)
lemma pairBox_compact (c : I → ℝ) (b : ℝ) : IsCompact (pairBox c b) :=
  (densityBox_compact c b).prod (densityBox_compact c b)

theorem history_pair_mem_tail {c : I → ℝ} {b C : ℝ} {Q : ℕ → I → ℝ}
    (hc : ∀ i,0<c i) (hcs : ∑ i,c i=1) (hb : 0≤b) (hC : 0<C)
    (hQ : ∀ n i,0<Q n i)
    (hrec : ∀ n i,sinkhorn (kernel c b) (fun i=>C*c i) (fun i=>C*c i) (extrap Q n) i=Q (n+2) i)
    (n : ℕ) : (historyP c b Q (n+1),historyZ c Q (n+1))∈pairBox c b := by
  refine ⟨⟨⟨?_,?_⟩,historyP_mean hc hb hQ (n+1)⟩,
    ⟨⟨?_,?_⟩,historyZ_mean hc hQ (n+1)⟩⟩
  · exact fun i=>(tailLower_le_inverse hc hb).trans (historyP_lower hc hcs hb hQ (n+1) i)
  · exact fun i=>historyP_upper hc hb hQ (n+1) i
  · exact fun i=>historyZ_lower_tail hc hcs hb hC hQ hrec n i
  · exact fun i=>density_le_bound hc (fun i=>(historyZ_pos hc hQ (n+1) i).le) (historyZ_mean hc hQ (n+1)) i

#print axioms history_pair_mem_tail
end
end BDRS.WeightedDiagonalDominant
