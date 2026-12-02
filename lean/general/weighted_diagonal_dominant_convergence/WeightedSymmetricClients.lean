import WeightedRank

namespace BDRS.WeightedDiagonalDominant
open BDRS.Cycle Filter
open scoped BigOperators Topology
noncomputable section
set_option maxHeartbeats 0
set_option linter.unusedSectionVars false
variable {I : Type*} [Fintype I] [Nonempty I] [DecidableEq I]

def diagonalEnhanced (beta : I → ℝ) (i j : I) : ℝ :=1+if i=j then beta i else 0
def reciprocalTotal (beta : I → ℝ) : ℝ :=∑ i,1/beta i
def reciprocalWeights (beta : I → ℝ) (i : I) : ℝ :=(1/beta i)/reciprocalTotal beta
def uniformWeights (I : Type*) [Fintype I] : I → ℝ:=fun _=>1/(Fintype.card I:ℝ)
def uniformKernel (b : ℝ) (i j : I) : ℝ:=1+if i=j then b else 0

lemma reciprocalTotal_pos {beta : I → ℝ} (hb : ∀ i,0<beta i) : 0<reciprocalTotal beta :=
  Finset.sum_pos (fun i _=>one_div_pos.2 (hb i)) Finset.univ_nonempty
lemma reciprocalWeights_pos {beta : I → ℝ} (hb : ∀ i,0<beta i) (i : I) :
    0<reciprocalWeights beta i:=div_pos (one_div_pos.2 (hb i)) (reciprocalTotal_pos hb)
lemma reciprocalWeights_sum {beta : I → ℝ} (hb : ∀ i,0<beta i) :
    ∑ i,reciprocalWeights beta i=1 :=by
  unfold reciprocalWeights
  rw [←Finset.sum_div]
  exact div_self (ne_of_gt (reciprocalTotal_pos hb))

lemma heterogeneous_kernel_identity {beta : I → ℝ} (hb : ∀ i,0<beta i) (i j : I) :
    kernel (reciprocalWeights beta) (1/reciprocalTotal beta) i j=
      reciprocalWeights beta j*diagonalEnhanced beta i j :=by
  by_cases hij : i=j
  · subst j
    simp only [kernel,diagonalEnhanced,ite_true,reciprocalWeights]
    field_simp [ne_of_gt (reciprocalTotal_pos hb),ne_of_gt (hb i)]
    <;> ring
  · simp [kernel,diagonalEnhanced,hij]

lemma heterogeneous_gauge_identity {beta : I → ℝ} (hb : ∀ i,0<beta i) :
    gaugedKernel (reciprocalWeights beta) (1/reciprocalTotal beta) (fun _=>1)
      (fun j=>1/reciprocalWeights beta j)=diagonalEnhanced beta :=by
  funext i j
  unfold gaugedKernel
  rw [heterogeneous_kernel_identity hb]
  field_simp [ne_of_gt (reciprocalWeights_pos hb j)]
  <;> ring

def heterogeneousLimit (beta : I → ℝ) (C : ℝ) (i j : I) : ℝ:=
  C/(1+1/reciprocalTotal beta)*reciprocalWeights beta i*diagonalEnhanced beta i j*reciprocalWeights beta j

theorem heterogeneous_original_limit {beta v : I → ℝ} {C : ℝ}
    (hb : ∀ i,0<beta i) (hC : 0<C) (hv : ∀ i,0<v i) :
    Tendsto (fun n=>((bdrsStep (fun i=>C*reciprocalWeights beta i)
      (fun i=>C*reciprocalWeights beta i))^[n] (diagonalEnhanced beta,v)).1)
        atTop (𝓝 (heterogeneousLimit beta C)) ∧
    (∀ i,∑ j,heterogeneousLimit beta C i j=C*reciprocalWeights beta i) ∧
    (∀ j,∑ i,heterogeneousLimit beta C i j=C*reciprocalWeights beta j) :=by
  have h:=weighted_gauged_original_limit (d:=fun _ : I=>1) (e:=fun j=>1/reciprocalWeights beta j)
    (reciprocalWeights_pos hb) (reciprocalWeights_sum hb)
    (one_div_pos.2 (reciprocalTotal_pos hb)).le hC (fun _=>by norm_num)
    (fun j=>one_div_pos.2 (reciprocalWeights_pos hb j)) hv
  rw [heterogeneous_gauge_identity hb] at h
  have heq : limitMatrix (reciprocalWeights beta) (1/reciprocalTotal beta) C=heterogeneousLimit beta C :=by
    funext i j
    unfold limitMatrix heterogeneousLimit
    rw [heterogeneous_kernel_identity hb]
    ring
  simpa only [heq] using h

theorem heterogeneous_limit_positive_factors {beta : I → ℝ} {C : ℝ}
    (hb : ∀ i,0<beta i) (hC : 0<C) :
    ∃ left right : I → ℝ,(∀ i,0<left i) ∧ (∀ j,0<right j) ∧
      heterogeneousLimit beta C=(fun i j=>left i*diagonalEnhanced beta i j*right j) :=by
  have hS : 0<1+1/reciprocalTotal beta:=by linarith [one_div_pos.2 (reciprocalTotal_pos hb)]
  refine ⟨fun i=>C*reciprocalWeights beta i/(1+1/reciprocalTotal beta),reciprocalWeights beta,
    fun i=>div_pos (mul_pos hC (reciprocalWeights_pos hb i)) hS,reciprocalWeights_pos hb,?_⟩
  funext i j
  unfold heterogeneousLimit
  ring

theorem heterogeneous_kernel_rank {beta : I → ℝ} (hb : ∀ i,0<beta i) :
    (Matrix.of (diagonalEnhanced beta)).rank=Fintype.card I :=by
  have h:=weighted_gauged_rank (reciprocalWeights_sum hb) (one_div_pos.2 (reciprocalTotal_pos hb))
    (fun _ : I=>by norm_num : ∀ _ : I,0<(1:ℝ)) (fun j=>one_div_pos.2 (reciprocalWeights_pos hb j))
  rw [heterogeneous_gauge_identity hb] at h
  exact h

lemma cardinal_pos : 0<(Fintype.card I:ℝ) :=by exact_mod_cast (Fintype.card_pos : 0<Fintype.card I)
lemma uniformWeights_pos (i : I) : 0<uniformWeights I i:=one_div_pos.2 cardinal_pos
lemma uniformWeights_sum : ∑ i : I,uniformWeights I i=1 :=by
  simp [uniformWeights,Finset.sum_const,nsmul_eq_mul,ne_of_gt (cardinal_pos (I:=I))]

lemma uniform_gauge_identity (b : ℝ) :
    gaugedKernel (uniformWeights I) (b/(Fintype.card I:ℝ))
      (fun _=>(Fintype.card I:ℝ)) (fun _=>1)=uniformKernel b :=by
  funext i j
  by_cases hij : i=j
  · subst j
    simp only [gaugedKernel,kernel,uniformWeights,uniformKernel,ite_true,mul_one]
    field_simp [ne_of_gt (cardinal_pos (I:=I))]
    <;> ring
  · simp [gaugedKernel,kernel,uniformWeights,uniformKernel,hij,ne_of_gt (cardinal_pos (I:=I))]

def uniformLimit (I : Type*) [Fintype I] [DecidableEq I] (b C : ℝ) (i j : I) : ℝ:=
  C*uniformKernel b i j/((Fintype.card I:ℝ)*((Fintype.card I:ℝ)+b))

theorem uniform_original_limit {v : I → ℝ} {b C : ℝ} (hb : 0≤b) (hC : 0<C) (hv : ∀ i,0<v i) :
    Tendsto (fun n=>((bdrsStep (fun _ : I=>C/(Fintype.card I:ℝ))
      (fun _ : I=>C/(Fintype.card I:ℝ)))^[n] (uniformKernel b,v)).1)
        atTop (𝓝 (uniformLimit I b C)) ∧
    (∀ i,∑ j,uniformLimit I b C i j=C/(Fintype.card I:ℝ)) ∧
    (∀ j,∑ i,uniformLimit I b C i j=C/(Fintype.card I:ℝ)) :=by
  have hN:=cardinal_pos (I:=I)
  have h:=weighted_gauged_original_limit (d:=fun _ : I=>(Fintype.card I:ℝ)) (e:=fun _ : I=>1)
    (uniformWeights_pos (I:=I)) (uniformWeights_sum (I:=I))
    (div_nonneg hb hN.le) hC (fun _ : I=>hN) (fun _ : I=>by norm_num) hv
  rw [uniform_gauge_identity] at h
  have heq : limitMatrix (uniformWeights I) (b/(Fintype.card I:ℝ)) C=uniformLimit I b C :=by
    funext i j
    by_cases hij : i=j
    · subst j
      simp only [limitMatrix,uniformLimit,kernel,uniformWeights,uniformKernel,ite_true]
      field_simp [ne_of_gt hN,ne_of_gt (by linarith : 0<(Fintype.card I:ℝ)+b)]
      <;> ring
    · simp only [limitMatrix,uniformLimit,kernel,uniformWeights,uniformKernel,if_neg hij,add_zero]
      field_simp [ne_of_gt hN,ne_of_gt (by linarith : 0<(Fintype.card I:ℝ)+b)]
      <;> ring
  simpa only [heq,uniformWeights,mul_one_div] using h

theorem uniform_limit_positive_factors {b C : ℝ} (hb : 0≤b) (hC : 0<C) :
    ∃ left right : I → ℝ,(∀ i,0<left i) ∧ (∀ j,0<right j) ∧
      uniformLimit I b C=(fun i j=>left i*uniformKernel b i j*right j) :=by
  have hN:=cardinal_pos (I:=I)
  refine ⟨fun _=>C/((Fintype.card I:ℝ)*((Fintype.card I:ℝ)+b)),fun _=>1,
    fun _=>div_pos hC (mul_pos hN (by linarith)),fun _=>by norm_num,?_⟩
  funext i j
  unfold uniformLimit
  ring

theorem uniform_kernel_rank {b : ℝ} (hb : 0<b) :
    (Matrix.of (uniformKernel b : I → I → ℝ)).rank=Fintype.card I :=by
  have hN:=cardinal_pos (I:=I)
  have h:=weighted_gauged_rank (uniformWeights_sum (I:=I)) (div_pos hb hN)
    (fun _ : I=>hN) (fun _ : I=>by norm_num : ∀ _ : I,0<(1:ℝ))
  rw [uniform_gauge_identity] at h
  exact h

#print axioms heterogeneous_original_limit
#print axioms heterogeneous_limit_positive_factors
#print axioms heterogeneous_kernel_rank
#print axioms uniform_original_limit
#print axioms uniform_limit_positive_factors
#print axioms uniform_kernel_rank
end
end BDRS.WeightedDiagonalDominant
