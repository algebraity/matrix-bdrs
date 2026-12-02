import TraceCovariance

namespace BDRS.DiagonalTrace
open scoped BigOperators
noncomputable section
set_option maxHeartbeats 350000

def probabilityL1 (p q : Index → ℝ) : ℝ := ∑ j,|p j-q j|
lemma probabilityL1_nonneg (p q : Index → ℝ) : 0≤probabilityL1 p q :=
  Finset.sum_nonneg (fun j _ => abs_nonneg (p j-q j))
lemma abs_coordinate_le_norm (x : Vec) (j : Index) : |x j|≤‖x‖ := by
  simpa only [Real.norm_eq_abs] using PiLp.norm_apply_le x j

lemma probabilityMean_abs_le {p : Index → ℝ} (hp : ∀ j,0≤p j) (hs : ∑ j,p j=1) (x : Vec) :
    |probabilityMean p x|≤‖x‖ := by
  calc
    _ ≤∑ j,|p j*x j| := Finset.abs_sum_le_sum_abs _ _
    _ =∑ j,p j*|x j| := by simp_rw [abs_mul,abs_of_nonneg (hp _)]
    _ ≤∑ j,p j*‖x‖ := Finset.sum_le_sum (fun j _ =>
      mul_le_mul_of_nonneg_left (abs_coordinate_le_norm x j) (hp j))
    _ =‖x‖ := by rw [←Finset.sum_mul,hs,one_mul]

lemma probabilityMean_difference (p q : Index → ℝ) (x : Vec) :
    probabilityMean p x-probabilityMean q x=∑ j,(p j-q j)*x j := by
  unfold probabilityMean
  rw [←Finset.sum_sub_distrib]
  apply Finset.sum_congr rfl
  intro j _
  ring
lemma probabilityMean_difference_abs (p q : Index → ℝ) (x : Vec) :
    |probabilityMean p x-probabilityMean q x|≤probabilityL1 p q*‖x‖ := by
  rw [probabilityMean_difference]
  calc
    _ ≤∑ j,|(p j-q j)*x j| := Finset.abs_sum_le_sum_abs _ _
    _ =∑ j,|p j-q j| * |x j| := by simp_rw [abs_mul]
    _ ≤∑ j,|p j-q j| * ‖x‖ := Finset.sum_le_sum (fun j _ =>
      mul_le_mul_of_nonneg_left (abs_coordinate_le_norm x j) (abs_nonneg _))
    _ =_ := by rw [←Finset.sum_mul]; rfl

lemma second_moment_difference_abs (p q : Index → ℝ) (x : Vec) :
    |(∑ j,p j*x j^2)-(∑ j,q j*x j^2)|≤probabilityL1 p q*‖x‖^2 := by
  have he : (∑ j,p j*x j^2)-(∑ j,q j*x j^2)=∑ j,(p j-q j)*x j^2 := by
    rw [←Finset.sum_sub_distrib]
    apply Finset.sum_congr rfl
    intro j _
    ring
  rw [he]
  calc
    _ ≤∑ j,|(p j-q j)*x j^2| := Finset.abs_sum_le_sum_abs _ _
    _ =∑ j,|p j-q j| * x j^2 := by
      apply Finset.sum_congr rfl
      intro j _
      rw [abs_mul,abs_of_nonneg (sq_nonneg (x j))]
    _ ≤∑ j,|p j-q j| * ‖x‖^2 := by
      apply Finset.sum_le_sum
      intro j _
      have hh := abs_coordinate_le_norm x j
      have hs : x j^2≤‖x‖^2 := by nlinarith [sq_abs (x j),abs_nonneg (x j),norm_nonneg x]
      exact mul_le_mul_of_nonneg_left hs (abs_nonneg _)
    _ =_ := by rw [←Finset.sum_mul]; rfl

theorem variance_perturbation_abs {p q : Index → ℝ}
    (hp : ∀ j,0≤p j) (hq : ∀ j,0≤q j) (hps : ∑ j,p j=1) (hqs : ∑ j,q j=1) (x : Vec) :
    |probabilityVariance p x-probabilityVariance q x|≤3*probabilityL1 p q*‖x‖^2 := by
  have hm := probabilityMean_difference_abs p q x
  have hsum : |probabilityMean p x+probabilityMean q x|≤2*‖x‖ := by
    calc
      _ ≤|probabilityMean p x|+|probabilityMean q x| := abs_add_le _ _
      _ ≤‖x‖+‖x‖ := add_le_add (probabilityMean_abs_le hp hps x) (probabilityMean_abs_le hq hqs x)
      _ =_ := by ring
  have hsquare : |(probabilityMean p x)^2-(probabilityMean q x)^2|≤
      (probabilityL1 p q*‖x‖)*(2*‖x‖) := by
    rw [show (probabilityMean p x)^2-(probabilityMean q x)^2=
      (probabilityMean p x-probabilityMean q x)*(probabilityMean p x+probabilityMean q x) by ring,abs_mul]
    exact mul_le_mul hm hsum (abs_nonneg _) (mul_nonneg (probabilityL1_nonneg p q) (norm_nonneg x))
  calc
    _ =|((∑ j,p j*x j^2)-(∑ j,q j*x j^2))-
        ((probabilityMean p x)^2-(probabilityMean q x)^2)| := by
      rw [variance_formula,variance_formula]
      congr 1
      ring
    _ ≤|(∑ j,p j*x j^2)-(∑ j,q j*x j^2)|+
        |(probabilityMean p x)^2-(probabilityMean q x)^2| := abs_sub _ _
    _ ≤probabilityL1 p q*‖x‖^2+(probabilityL1 p q*‖x‖)*(2*‖x‖) :=
      add_le_add (second_moment_difference_abs p q x) hsquare
    _ =_ := by ring

lemma variance_perturbation_upper {p q : Index → ℝ}
    (hp : ∀ j,0≤p j) (hq : ∀ j,0≤q j) (hps : ∑ j,p j=1) (hqs : ∑ j,q j=1) (x : Vec) :
    probabilityVariance p x≤probabilityVariance q x+3*probabilityL1 p q*‖x‖^2 := by
  have hh := variance_perturbation_abs hp hq hps hqs x
  have ha := le_abs_self (probabilityVariance p x-probabilityVariance q x)
  linarith

#print axioms variance_perturbation_abs
end
end BDRS.DiagonalTrace
