import TraceCovariance
import TraceGraph

namespace BDRS.DiagonalTrace
open scoped BigOperators
noncomputable section
set_option maxHeartbeats 600000

lemma variance_pairwise {p : Index → ℝ} (hs : ∑ j,p j=1) (x : Vec) :
    probabilityVariance p x =
      p 0*p 1*(x 0-x 1)^2 + p 0*p 2*(x 0-x 2)^2 +
        p 1*p 2*(x 1-x 2)^2 := by
  rw [variance_formula]
  unfold probabilityMean
  simp only [Fin.sum_univ_three] at hs ⊢
  linear_combination -(p 0*x 0^2+p 1*x 1^2+p 2*x 2^2)*hs

lemma sum_eq_two_support {p : Index → ℝ} {a b : Index} (hab : a≠b)
    (hsupp : ∀ j, j≠a → j≠b → p j=0) : (∑ j,p j)=p a+p b := by
  have h0 := hsupp 0
  have h1 := hsupp 1
  have h2 := hsupp 2
  fin_cases a <;> fin_cases b
  all_goals first
    | exact (hab rfl).elim
    | (norm_num at h0 h1 h2; simp_all [Fin.sum_univ_three] <;> ring)

lemma variance_two_support {p : Index → ℝ} (hs : ∑ j,p j=1)
    {a b : Index} (hab : a≠b) (hsupp : ∀ j, j≠a → j≠b → p j=0) (x : Vec) :
    probabilityVariance p x=p a*p b*(x a-x b)^2 := by
  have h0 := hsupp 0
  have h1 := hsupp 1
  have h2 := hsupp 2
  rw [variance_pairwise hs]
  fin_cases a <;> fin_cases b
  all_goals first
    | exact (hab rfl).elim
    | (norm_num at h0 h1 h2; simp_all <;> ring)

lemma variance_two_support_le {p : Index → ℝ} (hs : ∑ j,p j=1)
    {a b : Index} (hab : a≠b) (hsupp : ∀ j, j≠a → j≠b → p j=0) (x : Vec) :
    probabilityVariance p x≤(1:ℝ)/4*(x a-x b)^2 := by
  have hsum : p a+p b=1 := (sum_eq_two_support hab hsupp).symm.trans hs
  have hprod : p a*p b≤(1:ℝ)/4 := by nlinarith [sq_nonneg (p a-p b)]
  rw [variance_two_support hs hab hsupp]
  exact mul_le_mul_of_nonneg_right hprod (sq_nonneg _)

lemma variance_diagonal_support {p : Index → ℝ} (hs : ∑ j,p j=1)
    (a : Index) (hsupp : ∀ j, j≠a → p j=0) (x : Vec) :
    probabilityVariance p x=0 := by
  have h0 := hsupp 0
  have h1 := hsupp 1
  have h2 := hsupp 2
  rw [variance_pairwise hs]
  fin_cases a <;> norm_num at h0 h1 h2 <;> simp_all

lemma head_path_norm_bound (a : Index) (x : Vec) :
    (∑ i,(x i-x a)^2)≤3*‖x‖^2 := by
  have hexact : 3*‖x‖^2-(∑ i,(x i-x a)^2)=
      (1:ℝ)/2*(∑ i,if i=a then 0 else (x a+2*x i)^2) := by
    rw [EuclideanSpace.real_norm_sq_eq]
    fin_cases a
    · simp only [Fin.sum_univ_three]
      change 3*(x 0^2+x 1^2+x 2^2)-
        ((x 0-x 0)^2+(x 1-x 0)^2+(x 2-x 0)^2)=
        (1:ℝ)/2*(0+(x 0+2*x 1)^2+(x 0+2*x 2)^2)
      ring
    · simp only [Fin.sum_univ_three]
      change 3*(x 0^2+x 1^2+x 2^2)-
        ((x 0-x 1)^2+(x 1-x 1)^2+(x 2-x 1)^2)=
        (1:ℝ)/2*((x 1+2*x 0)^2+0+(x 1+2*x 2)^2)
      ring
    · simp only [Fin.sum_univ_three]
      change 3*(x 0^2+x 1^2+x 2^2)-
        ((x 0-x 2)^2+(x 1-x 2)^2+(x 2-x 2)^2)=
        (1:ℝ)/2*((x 2+2*x 0)^2+(x 2+2*x 1)^2+0)
      ring
  have hn : 0≤∑ i,if i=a then 0 else (x a+2*x i)^2 :=
    Finset.sum_nonneg (fun i _ => by split_ifs <;> positivity)
  linarith

/-- All off-support is in one row, so there is only one nonzero covariance. -/
lemma source_support_variance_bound {P : Index → Index → ℝ}
    (hp : ∀ i j,0≤P i j) (hs : ∀ i,∑ j,P i j=1)
    (s : Index) (hsupp : ∀ i j,i≠j → P i j≠0 → i=s) (x : Vec) :
    (∑ i,probabilityVariance (P i) x)≤(3:ℝ)/4*‖x‖^2 := by
  have hz (i : Index) (hi : i≠s) : probabilityVariance (P i) x=0 := by
    apply variance_diagonal_support (hs i) i
    intro j hji
    by_contra hh
    exact hi (hsupp i j hji.symm hh)
  have hsum : (∑ i,probabilityVariance (P i) x)=probabilityVariance (P s) x := by
    apply Finset.sum_eq_single s
    · intro i _ hi
      exact hz i hi
    · intro hh
      exact (hh (Finset.mem_univ s)).elim
  rw [hsum]
  have hhalf := variance_le_half (hp s) (hs s) x
  nlinarith [sq_nonneg ‖x‖]

/-- Common-head binary rows sum to at most the quarter path Laplacian. -/
lemma head_support_variance_bound {P : Index → Index → ℝ}
    (_hp : ∀ i j,0≤P i j) (hs : ∀ i,∑ j,P i j=1)
    (a : Index) (hsupp : ∀ i j,i≠j → P i j≠0 → j=a) (x : Vec) :
    (∑ i,probabilityVariance (P i) x)≤(3:ℝ)/4*‖x‖^2 := by
  have hrow (i : Index) : probabilityVariance (P i) x≤(1:ℝ)/4*(x i-x a)^2 := by
    by_cases hi : i=a
    · subst i
      have hz : probabilityVariance (P a) x=0 := by
        apply variance_diagonal_support (hs a) a
        intro j hja
        by_contra hh
        exact hja (hsupp a j hja.symm hh)
      rw [hz]
      simp
    · apply variance_two_support_le (hs i) hi
      intro j hji hja
      by_contra hh
      exact hja (hsupp i j hji.symm hh)
  calc
    (∑ i,probabilityVariance (P i) x)≤∑ i,(1:ℝ)/4*(x i-x a)^2 :=
      Finset.sum_le_sum (fun i _ => hrow i)
    _ =(1:ℝ)/4*∑ i,(x i-x a)^2 := (Finset.mul_sum _ _ _).symm
    _ ≤(1:ℝ)/4*(3*‖x‖^2) :=
      mul_le_mul_of_nonneg_left (head_path_norm_bound a x) (by norm_num)
    _ =(3:ℝ)/4*‖x‖^2 := by ring

/-- The finite star-support classification supplies the actual 3/4 bound. -/
theorem star_support_variance_bound {P : Index → Index → ℝ}
    (hp : ∀ i j,0≤P i j) (hs : ∀ i,∑ j,P i j=1)
    (hstar : (∃ s,∀ i j,i≠j → P i j≠0 → i=s) ∨
      (∃ a,∀ i j,i≠j → P i j≠0 → j=a)) (x : Vec) :
    (∑ i,probabilityVariance (P i) x)≤(3:ℝ)/4*‖x‖^2 := by
  rcases hstar with ⟨s,hsource⟩ | ⟨a,hhead⟩
  · exact source_support_variance_bound hp hs s hsource x
  · exact head_support_variance_bound hp hs a hhead x

#print axioms star_support_variance_bound
end
end BDRS.DiagonalTrace
