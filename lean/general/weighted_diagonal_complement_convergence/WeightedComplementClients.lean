import WeightedComplementRank
import WeightedSymmetricClients

namespace BDRS.WeightedDiagonalComplement
open BDRS.Cycle BDRS.WeightedDiagonalDominant Filter
open scoped BigOperators Topology
noncomputable section
set_option maxHeartbeats 0
set_option linter.unusedSectionVars false
variable {I : Type*} [Fintype I] [Nonempty I] [DecidableEq I]

def diagonalReduced (beta : I → ℝ) (i j : I) : ℝ:=1-if i=j then beta i else 0
def reducedLimit (beta : I → ℝ) (C : ℝ) (i j : I) : ℝ:=
  C/(1-1/reciprocalTotal beta)*reciprocalWeights beta i*diagonalReduced beta i j*reciprocalWeights beta j

lemma reduced_parameter_valid {beta : I → ℝ} (hb : ∀ i,0<beta i) (hb1 : ∀ i,beta i<1) (i : I) :
    0<reciprocalWeights beta i-1/reciprocalTotal beta := by
  have hh : 1<1/beta i := (lt_div_iff₀ (hb i)).2 (by simpa using hb1 i)
  unfold reciprocalWeights
  exact sub_pos.2 ((div_lt_div_iff_of_pos_right (reciprocalTotal_pos hb)).2 hh)

lemma reduced_kernel_identity {beta : I → ℝ} (hb : ∀ i,0<beta i) (i j : I) :
    kernel (reciprocalWeights beta) (-(1/reciprocalTotal beta)) i j=
      reciprocalWeights beta j*diagonalReduced beta i j := by
  by_cases hij : i=j
  · subst j
    simp only [kernel,diagonalReduced,ite_true,reciprocalWeights]
    field_simp [ne_of_gt (reciprocalTotal_pos hb),ne_of_gt (hb i)]
    <;> ring
  · simp [kernel,diagonalReduced,hij]

lemma reduced_gauge_identity {beta : I → ℝ} (hb : ∀ i,0<beta i) :
    gaugedKernel (reciprocalWeights beta) (-(1/reciprocalTotal beta))
      (fun _=>1) (fun j=>1/reciprocalWeights beta j)=diagonalReduced beta := by
  funext i j
  unfold gaugedKernel
  rw [reduced_kernel_identity hb]
  field_simp [ne_of_gt (reciprocalWeights_pos hb j)]
  <;> ring

theorem reduced_original_limit {beta v : I → ℝ} {C : ℝ} (hb : ∀ i,0<beta i)
    (hb1 : ∀ i,beta i<1) (hC : 0<C) (hv : ∀ i,0<v i) :
    Tendsto (fun n=>((bdrsStep (fun i=>C*reciprocalWeights beta i)
      (fun i=>C*reciprocalWeights beta i))^[n] (diagonalReduced beta,v)).1)
      atTop (𝓝 (reducedLimit beta C)) ∧
    (∀ i,∑ j,reducedLimit beta C i j=C*reciprocalWeights beta i) ∧
    (∀ j,∑ i,reducedLimit beta C i j=C*reciprocalWeights beta j) := by
  have hvalid (i : I) : 0<reciprocalWeights beta i+ -(1/reciprocalTotal beta):=by
    simpa only [sub_eq_add_neg] using reduced_parameter_valid hb hb1 i
  have h:=signed_gauged_original_limit (d:=fun _ : I=>1) (e:=fun j=>1/reciprocalWeights beta j)
    (reciprocalWeights_pos hb) (reciprocalWeights_sum hb) hvalid hC (fun _=>by norm_num)
    (fun j=>one_div_pos.2 (reciprocalWeights_pos hb j)) hv
  rw [reduced_gauge_identity hb] at h
  have he : limitMatrix (reciprocalWeights beta) (-(1/reciprocalTotal beta)) C=reducedLimit beta C := by
    funext i j
    unfold limitMatrix reducedLimit
    rw [reduced_kernel_identity hb]
    ring
  simpa only [he] using h

theorem reduced_limit_positive_factors {beta : I → ℝ} {C : ℝ} (hb : ∀ i,0<beta i)
    (hb1 : ∀ i,beta i<1) (hC : 0<C) :
    ∃ left right : I → ℝ,(∀ i,0<left i) ∧ (∀ j,0<right j) ∧
      reducedLimit beta C=(fun i j=>left i*diagonalReduced beta i j*right j) := by
  have hS : 0<1-1/reciprocalTotal beta:=by
    have h:=signed_total_pos (reciprocalWeights_pos hb) (reciprocalWeights_sum hb)
      (fun i=>show 0<reciprocalWeights beta i+ -(1/reciprocalTotal beta) by
        simpa only [sub_eq_add_neg] using reduced_parameter_valid hb hb1 i)
    simpa only [sub_eq_add_neg] using h
  refine ⟨fun i=>C*reciprocalWeights beta i/(1-1/reciprocalTotal beta),reciprocalWeights beta,
    fun i=>div_pos (mul_pos hC (reciprocalWeights_pos hb i)) hS,reciprocalWeights_pos hb,?_⟩
  funext i j
  unfold reducedLimit
  ring

theorem reduced_kernel_rank {beta : I → ℝ} (hb : ∀ i,0<beta i) (hb1 : ∀ i,beta i<1) :
    (Matrix.of (diagonalReduced beta)).rank=Fintype.card I := by
  have h:=signed_weighted_gauged_rank (reciprocalWeights_pos hb) (reciprocalWeights_sum hb)
    (fun i=>show 0<reciprocalWeights beta i+ -(1/reciprocalTotal beta) by
      simpa only [sub_eq_add_neg] using reduced_parameter_valid hb hb1 i)
    (neg_ne_zero.2 (ne_of_gt (one_div_pos.2 (reciprocalTotal_pos hb))))
    (fun _ : I=>by norm_num : ∀ _ : I,0<(1:ℝ))
    (fun j=>one_div_pos.2 (reciprocalWeights_pos hb j))
  rw [reduced_gauge_identity hb] at h
  exact h

lemma uniform_signed_valid {b : ℝ} (hb : -1<b) (i : I) :
    0<uniformWeights I i+b/(Fintype.card I:ℝ) := by
  unfold uniformWeights
  rw [←add_div]
  exact div_pos (by linarith) cardinal_pos

lemma uniform_signed_total {b : ℝ} (hb : -1<b) : 0<(Fintype.card I:ℝ)+b := by
  have hN : (1:ℝ)≤(Fintype.card I:ℝ):=by
    exact_mod_cast (show 1≤Fintype.card I from Fintype.card_pos)
  linarith

theorem signed_uniform_original_limit {v : I → ℝ} {b C : ℝ} (hb : -1<b) (hC : 0<C) (hv : ∀ i,0<v i) :
    Tendsto (fun n=>((bdrsStep (fun _ : I=>C/(Fintype.card I:ℝ))
      (fun _ : I=>C/(Fintype.card I:ℝ)))^[n] (uniformKernel b,v)).1)
      atTop (𝓝 (uniformLimit I b C)) ∧
    (∀ i,∑ j,uniformLimit I b C i j=C/(Fintype.card I:ℝ)) ∧
    (∀ j,∑ i,uniformLimit I b C i j=C/(Fintype.card I:ℝ)) := by
  have hN:=cardinal_pos (I:=I)
  have h:=signed_gauged_original_limit (d:=fun _ : I=>(Fintype.card I:ℝ)) (e:=fun _ : I=>1)
    (uniformWeights_pos (I:=I)) (uniformWeights_sum (I:=I)) (uniform_signed_valid hb) hC
    (fun _ : I=>hN) (fun _ : I=>by norm_num) hv
  rw [uniform_gauge_identity] at h
  have heq : limitMatrix (uniformWeights I) (b/(Fintype.card I:ℝ)) C=uniformLimit I b C := by
    funext i j
    by_cases hij : i=j
    · subst j
      simp only [limitMatrix,uniformLimit,kernel,uniformWeights,uniformKernel,ite_true]
      field_simp [ne_of_gt hN,ne_of_gt (uniform_signed_total (I:=I) hb)]
      <;> ring
    · simp only [limitMatrix,uniformLimit,kernel,uniformWeights,uniformKernel,if_neg hij,add_zero]
      field_simp [ne_of_gt hN,ne_of_gt (uniform_signed_total (I:=I) hb)]
      <;> ring
  simpa only [heq,uniformWeights,mul_one_div] using h

theorem signed_uniform_limit_positive_factors {b C : ℝ} (hb : -1<b) (hC : 0<C) :
    ∃ left right : I → ℝ,(∀ i,0<left i) ∧ (∀ j,0<right j) ∧
      uniformLimit I b C=(fun i j=>left i*uniformKernel b i j*right j) := by
  refine ⟨fun _=>C/((Fintype.card I:ℝ)*((Fintype.card I:ℝ)+b)),fun _=>1,
    fun _=>div_pos hC (mul_pos cardinal_pos (uniform_signed_total (I:=I) hb)),fun _=>by norm_num,?_⟩
  funext i j
  unfold uniformLimit
  ring

theorem signed_uniform_kernel_rank {b : ℝ} (hb : -1<b) (hb0 : b≠0) :
    (Matrix.of (uniformKernel b : I → I → ℝ)).rank=Fintype.card I := by
  have h:=signed_weighted_gauged_rank (uniformWeights_pos (I:=I)) (uniformWeights_sum (I:=I))
    (uniform_signed_valid hb) (div_ne_zero hb0 (ne_of_gt (cardinal_pos (I:=I))))
    (fun _ : I=>cardinal_pos (I:=I)) (fun _ : I=>by norm_num : ∀ _ : I,0<(1:ℝ))
  rw [uniform_gauge_identity] at h
  exact h

#print axioms reduced_original_limit
#print axioms reduced_limit_positive_factors
#print axioms reduced_kernel_rank
#print axioms signed_uniform_original_limit
#print axioms signed_uniform_limit_positive_factors
#print axioms signed_uniform_kernel_rank
end
end BDRS.WeightedDiagonalComplement
