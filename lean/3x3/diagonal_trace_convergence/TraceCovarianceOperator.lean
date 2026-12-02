import TraceHessianNorm

namespace BDRS.DiagonalTrace
open scoped BigOperators
noncomputable section
set_option maxHeartbeats 450000

def coordinateProduct (x y : Vec) : Vec := vec (fun j => x j*y j)
lemma coordinateProduct_norm_le (x y : Vec) : ‖coordinateProduct x y‖≤‖x‖*‖y‖ := by
  have hsq (j : Index) : y j^2≤‖y‖^2 := by
    have hh := abs_coordinate_le_norm y j
    nlinarith [sq_abs (y j),abs_nonneg (y j),norm_nonneg y]
  have hs : ‖coordinateProduct x y‖^2≤‖x‖^2*‖y‖^2 := by
    rw [EuclideanSpace.real_norm_sq_eq,EuclideanSpace.real_norm_sq_eq]
    calc
      (∑ j,coordinateProduct x y j^2)=(∑ j,x j^2*y j^2) := by
        apply Finset.sum_congr rfl
        intro j _
        change (x j*y j)^2=_
        ring
      _ ≤∑ j,x j^2*‖y‖^2 := Finset.sum_le_sum (fun j _ =>
        mul_le_mul_of_nonneg_left (hsq j) (sq_nonneg (x j)))
      _ =(∑ j,x j^2)*‖y‖^2 := by rw [Finset.sum_mul]
  nlinarith [norm_nonneg (coordinateProduct x y),norm_nonneg x,norm_nonneg y,
    mul_nonneg (norm_nonneg x) (norm_nonneg y)]

lemma probability_vector_norm_le_one {p : Index → ℝ} (hp : ∀ j,0≤p j) (hs : ∑ j,p j=1) :
    ‖vec p‖≤1 := by
  have hpiece (j : Index) : p j^2≤p j := by
    have hh : p j≤1 := by
      rw [←hs]
      exact Finset.single_le_sum (fun k _ => hp k) (Finset.mem_univ j)
    nlinarith [hp j]
  have hh : ‖vec p‖^2≤1 := by
    rw [EuclideanSpace.real_norm_sq_eq]
    exact (Finset.sum_le_sum (fun j _ => hpiece j)).trans_eq hs
  nlinarith [norm_nonneg (vec p)]
lemma probabilityMean_inner (p : Index → ℝ) (x : Vec) :
    probabilityMean p x=inner ℝ (vec p) x := by rw [inner_formula]; rfl

lemma covariance_difference_identity (p q : Index → ℝ) (x : Vec) :
    (covarianceCLM p-covarianceCLM q) x=
      coordinateProduct (vec p-vec q) x-probabilityMean p x • (vec p-vec q)-
        (probabilityMean p x-probabilityMean q x) • vec q := by
  ext j
  change p j*(x j-probabilityMean p x)-q j*(x j-probabilityMean q x)=
    (p j-q j)*x j-probabilityMean p x*(p j-q j)-(probabilityMean p x-probabilityMean q x)*q j
  ring

lemma covariance_difference_apply_norm {p q : Index → ℝ}
    (hp : ∀ j,0≤p j) (hq : ∀ j,0≤q j) (hps : ∑ j,p j=1) (hqs : ∑ j,q j=1) (x : Vec) :
    ‖(covarianceCLM p-covarianceCLM q) x‖≤3*‖vec p-vec q‖*‖x‖ := by
  have hmean := probabilityMean_abs_le hp hps x
  have hqnorm := probability_vector_norm_le_one hq hqs
  have hdiff : |probabilityMean p x-probabilityMean q x|≤‖vec p-vec q‖*‖x‖ := by
    rw [probabilityMean_inner,probabilityMean_inner,←inner_sub_left]
    exact abs_real_inner_le_norm _ _
  have hterm1 : ‖probabilityMean p x • (vec p-vec q)‖≤‖x‖*‖vec p-vec q‖ := by
    rw [norm_smul,Real.norm_eq_abs]
    exact mul_le_mul_of_nonneg_right hmean (norm_nonneg _)
  have hterm2 : ‖(probabilityMean p x-probabilityMean q x) • vec q‖≤‖vec p-vec q‖*‖x‖ := by
    rw [norm_smul,Real.norm_eq_abs]
    calc
      _ ≤(‖vec p-vec q‖*‖x‖)*1 := mul_le_mul hdiff hqnorm (norm_nonneg _)
        (mul_nonneg (norm_nonneg _) (norm_nonneg _))
      _ =_ := mul_one _
  rw [covariance_difference_identity]
  calc
    _ ≤‖coordinateProduct (vec p-vec q) x-probabilityMean p x • (vec p-vec q)‖+
        ‖(probabilityMean p x-probabilityMean q x) • vec q‖ := norm_sub_le _ _
    _ ≤(‖coordinateProduct (vec p-vec q) x‖+‖probabilityMean p x • (vec p-vec q)‖)+
        ‖(probabilityMean p x-probabilityMean q x) • vec q‖ :=
      add_le_add (norm_sub_le _ _) le_rfl
    _ ≤(‖vec p-vec q‖*‖x‖+‖x‖*‖vec p-vec q‖)+‖vec p-vec q‖*‖x‖ :=
      add_le_add (add_le_add (coordinateProduct_norm_le _ _) hterm1) hterm2
    _ =_ := by ring

theorem covariance_difference_operator_norm {p q : Index → ℝ}
    (hp : ∀ j,0≤p j) (hq : ∀ j,0≤q j) (hps : ∑ j,p j=1) (hqs : ∑ j,q j=1) :
    ‖covarianceCLM p-covarianceCLM q‖≤3*‖vec p-vec q‖ := by
  apply ContinuousLinearMap.opNorm_le_bound _ (mul_nonneg (by norm_num) (norm_nonneg _))
  exact covariance_difference_apply_norm hp hq hps hqs

theorem covariance_operator_norm_half {p : Index → ℝ} (hp : ∀ j,0≤p j) (hs : ∑ j,p j=1) :
    ‖covarianceCLM p‖≤(1:ℝ)/2 := by
  apply gram_operator_norm_le _ (by norm_num)
  · intro h
    rw [covariance_inner]
    exact variance_nonneg hp hs h
  · intro h v
    simp_rw [covariance_inner]
    exact covariance_cauchy hp hs h v
  · intro h
    rw [covariance_inner]
    exact variance_le_half hp hs h

#print axioms covariance_difference_operator_norm
#print axioms covariance_operator_norm_half
end
end BDRS.DiagonalTrace
