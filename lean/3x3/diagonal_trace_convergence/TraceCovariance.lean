import TraceCentered
import ArcCovarianceTools

namespace BDRS.DiagonalTrace
open scoped BigOperators
noncomputable section
set_option maxHeartbeats 400000

def probabilityMean (p : Index → ℝ) (x : Vec) : ℝ := ∑ j,p j*x j
def probabilityCov (p : Index → ℝ) (x y : Vec) : ℝ :=
  BDRS.GlobalArc.covariance p (fun j => x j) (fun j => y j)
def probabilityVariance (p : Index → ℝ) (x : Vec) : ℝ := probabilityCov p x x
def covarianceVector (p : Index → ℝ) (x : Vec) : Vec :=
  vec (fun j => p j*(x j-probabilityMean p x))

lemma probabilityMean_add (p : Index → ℝ) (x y : Vec) :
    probabilityMean p (x+y)=probabilityMean p x+probabilityMean p y := by
  unfold probabilityMean
  change (∑ j,p j*(x j+y j))=_
  simp_rw [mul_add]
  rw [Finset.sum_add_distrib]
lemma probabilityMean_smul (p : Index → ℝ) (a : ℝ) (x : Vec) :
    probabilityMean p (a • x)=a*probabilityMean p x := by
  unfold probabilityMean
  change (∑ j,p j*(a*x j))=_
  rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro j _
  ring
def covarianceLinear (p : Index → ℝ) : Vec →ₗ[ℝ] Vec where
  toFun := covarianceVector p
  map_add' x y := by
    ext j
    change p j*((x j+y j)-probabilityMean p (x+y))=
      p j*(x j-probabilityMean p x)+p j*(y j-probabilityMean p y)
    rw [probabilityMean_add]
    ring
  map_smul' a x := by
    ext j
    change p j*(a*x j-probabilityMean p (a • x))=a*(p j*(x j-probabilityMean p x))
    rw [probabilityMean_smul]
    ring
def covarianceCLM (p : Index → ℝ) : Vec →L[ℝ] Vec := (covarianceLinear p).toContinuousLinearMap

lemma covariance_inner (p : Index → ℝ) (x y : Vec) :
    inner ℝ x (covarianceCLM p y)=probabilityCov p x y := by
  calc
    _ =∑ j,(p j*x j*y j-probabilityMean p y*(p j*x j)) := by
      rw [inner_formula]
      apply Finset.sum_congr rfl
      intro j _
      change x j*(p j*(y j-probabilityMean p y))=_
      ring
    _ =_ := by
      rw [Finset.sum_sub_distrib,←Finset.mul_sum]
      dsimp [probabilityCov,BDRS.GlobalArc.covariance,BDRS.GlobalArc.average,probabilityMean]
      ring
lemma covariance_symm (p : Index → ℝ) (x y : Vec) : probabilityCov p x y=probabilityCov p y x := by
  unfold probabilityCov BDRS.GlobalArc.covariance BDRS.GlobalArc.average
  have hh : (∑ j,p j*x j*y j)=∑ j,p j*y j*x j := by
    apply Finset.sum_congr rfl
    intro j _
    ring
  rw [hh]
  ring
lemma variance_formula (p : Index → ℝ) (x : Vec) :
    probabilityVariance p x=(∑ j,p j*x j^2)-(probabilityMean p x)^2 := by
  unfold probabilityVariance probabilityCov BDRS.GlobalArc.covariance BDRS.GlobalArc.average probabilityMean
  congr 1
  · apply Finset.sum_congr rfl
    intro j _
    ring
  · ring
lemma variance_centered {p : Index → ℝ} (hs : ∑ j,p j=1) (x : Vec) :
    probabilityVariance p x=∑ j,p j*(x j-probabilityMean p x)^2 := by
  unfold probabilityVariance probabilityCov
  rw [BDRS.GlobalArc.covariance_centered hs]
  apply Finset.sum_congr rfl
  intro j _
  dsimp [BDRS.GlobalArc.average,probabilityMean]
  ring
lemma variance_nonneg {p : Index → ℝ} (hp : ∀ j,0≤p j) (hs : ∑ j,p j=1) (x : Vec) :
    0≤probabilityVariance p x := by
  rw [variance_centered hs]
  exact Finset.sum_nonneg (fun j _ => mul_nonneg (hp j) (sq_nonneg _))
lemma covariance_cauchy {p : Index → ℝ} (hp : ∀ j,0≤p j) (hs : ∑ j,p j=1) (x y : Vec) :
    (probabilityCov p x y)^2≤probabilityVariance p x*probabilityVariance p y :=
  BDRS.GlobalArc.covariance_cauchy hp hs

lemma variance_zero_forces_constant {p : Index → ℝ}
    (hp : ∀ j,0<p j) (hs : ∑ j,p j=1) {x : Vec} (hv : probabilityVariance p x=0) :
    ∀ j,x j=probabilityMean p x := by
  have hz : (∑ j,p j*(x j-probabilityMean p x)^2)=0 := by rw [←variance_centered hs,hv]
  have hpieces := (Finset.sum_eq_zero_iff_of_nonneg
    (fun j _ => mul_nonneg (hp j).le (sq_nonneg (x j-probabilityMean p x)))).1 hz
  intro j
  have hh := hpieces j (Finset.mem_univ j)
  have hsquare : (x j-probabilityMean p x)^2=0 := (mul_eq_zero.1 hh).resolve_left (ne_of_gt (hp j))
  nlinarith [sq_nonneg (x j-probabilityMean p x)]
lemma variance_pos_mean_zero {p : Index → ℝ} (hp : ∀ j,0<p j) (hs : ∑ j,p j=1)
    {x : Vec} (hx : MeanZero x) (hne : x≠0) : 0<probabilityVariance p x := by
  have hn := variance_nonneg (fun j => (hp j).le) hs x
  by_contra hh
  have hv : probabilityVariance p x=0 := le_antisymm (le_of_not_gt hh) hn
  have hc := variance_zero_forces_constant hp hs hv
  have hm : probabilityMean p x=0 := by
    have hsum : (∑ j,x j)=3*probabilityMean p x := by simp_rw [hc]; norm_num
    rw [hx] at hsum
    linarith
  apply hne
  ext j
  change x j=0
  rw [hc j,hm]

/-- A finite exact SOS supplies the global one-row covariance norm bound. -/
lemma variance_half_sos {p : Index → ℝ} (hs : ∑ j,p j=1) (x : Vec) :
    (1:ℝ)/2*‖x‖^2-probabilityVariance p x=
      2*(∑ j,(p j-(1:ℝ)/2)^2*x j^2)+
      p 0*p 1*(x 0+x 1)^2+p 0*p 2*(x 0+x 2)^2+p 1*p 2*(x 1+x 2)^2 := by
  rw [variance_formula,EuclideanSpace.real_norm_sq_eq]
  simp only [Fin.sum_univ_three] at hs ⊢
  dsimp [probabilityMean]
  simp only [Fin.sum_univ_three]
  linear_combination -(p 0*x 0^2+p 1*x 1^2+p 2*x 2^2)*hs
lemma variance_le_half {p : Index → ℝ} (hp : ∀ j,0≤p j) (hs : ∑ j,p j=1) (x : Vec) :
    probabilityVariance p x≤(1:ℝ)/2*‖x‖^2 := by
  have hh := variance_half_sos hs x
  have hsum : 0≤∑ j,(p j-(1:ℝ)/2)^2*x j^2 :=
    Finset.sum_nonneg (fun j _ => mul_nonneg (sq_nonneg _) (sq_nonneg _))
  have h01 := mul_nonneg (mul_nonneg (hp 0) (hp 1)) (sq_nonneg (x 0+x 1))
  have h02 := mul_nonneg (mul_nonneg (hp 0) (hp 2)) (sq_nonneg (x 0+x 2))
  have h12 := mul_nonneg (mul_nonneg (hp 1) (hp 2)) (sq_nonneg (x 1+x 2))
  linarith

#print axioms covariance_inner
#print axioms variance_pos_mean_zero
#print axioms variance_le_half
end
end BDRS.DiagonalTrace
