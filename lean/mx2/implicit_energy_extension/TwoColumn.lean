import ScalarBridge
import Mathlib.Tactic
import Mathlib.Analysis.SpecialFunctions.Log.Deriv

namespace BDRS.TwoColumn
noncomputable section
open Filter Set
open scoped Topology BigOperators
variable {I : Type*} [Fintype I] [Nonempty I]

def mass (r : I → ℝ) : ℝ := ∑ i, r i
def H1 (r k : I → ℝ) (z : ℝ) : ℝ := ∑ i, r i/(z+k i)
def H2 (r k : I → ℝ) (z : ℝ) : ℝ := ∑ i, r i*k i/(z+k i)
def A2 (r k : I → ℝ) (z : ℝ) : ℝ := ∑ i, r i/(z+k i)^2
def B2 (r k : I → ℝ) (z : ℝ) : ℝ := ∑ i, r i*k i/(z+k i)^2
def sigma (r k : I → ℝ) (β t : ℝ) : ℝ :=
  Real.log β + Real.log (H2 r k (Real.exp t))-Real.log (H1 r k (Real.exp t))

lemma mass_pos {r : I → ℝ} (hr : ∀ i, 0 < r i) : 0 < mass r :=
  Finset.sum_pos (fun i _ => hr i) Finset.univ_nonempty
lemma H1_pos {r k : I → ℝ} {z : ℝ} (hr : ∀ i, 0 < r i)
    (hk : ∀ i, 0 < k i) (hz : 0 < z) : 0 < H1 r k z :=
  Finset.sum_pos (fun i _ => div_pos (hr i) (add_pos hz (hk i))) Finset.univ_nonempty
lemma H2_pos {r k : I → ℝ} {z : ℝ} (hr : ∀ i, 0 < r i)
    (hk : ∀ i, 0 < k i) (hz : 0 < z) : 0 < H2 r k z :=
  Finset.sum_pos (fun i _ => div_pos (mul_pos (hr i) (hk i))
    (add_pos hz (hk i))) Finset.univ_nonempty

lemma H2_identity {r k : I → ℝ} {z : ℝ} (hk : ∀ i, 0 < k i) (hz : 0 < z) :
    H2 r k z = mass r-z*H1 r k z := by
  unfold H2 mass H1
  rw [Finset.mul_sum,←Finset.sum_sub_distrib]
  apply Finset.sum_congr rfl
  intro i _
  field_simp [ne_of_gt (add_pos hz (hk i))]
  <;> ring

lemma B2_identity {r k : I → ℝ} {z : ℝ} (hk : ∀ i, 0 < k i) (hz : 0 < z) :
    B2 r k z = H1 r k z-z*A2 r k z := by
  unfold B2 H1 A2
  rw [Finset.mul_sum,←Finset.sum_sub_distrib]
  apply Finset.sum_congr rfl
  intro i _
  field_simp [ne_of_gt (add_pos hz (hk i))]
  <;> ring

lemma variance_identity {r a : I → ℝ} (hR : mass r ≠ 0) :
    mass r*(∑ i, r i*(a i)^2)-(∑ i, r i*a i)^2 =
      mass r*(∑ i, r i*(a i-(∑ j, r j*a j)/mass r)^2) := by
  let v := (∑ j, r j*a j)/mass r
  have hi : (∑ i, r i*(a i-v)^2) =
      (∑ i, r i*(a i)^2)-2*v*(∑ i, r i*a i)+v^2*mass r := by
    calc
      (∑ i, r i*(a i-v)^2) = ∑ i, (r i*(a i)^2-2*v*(r i*a i)+v^2*r i) := by
        apply Finset.sum_congr rfl
        intro i _
        ring
      _ = _ := by simp [Finset.sum_add_distrib,Finset.sum_sub_distrib,Finset.mul_sum,mass]
  rw [hi]
  dsimp [v]
  field_simp [hR]
  <;> ring

lemma variance_nonneg {r a : I → ℝ} (hr : ∀ i, 0 < r i) :
    0 ≤ mass r*(∑ i, r i*(a i)^2)-(∑ i, r i*a i)^2 := by
  rw [variance_identity (ne_of_gt (mass_pos hr))]
  exact mul_nonneg (mass_pos hr).le
    (Finset.sum_nonneg (fun i _ => mul_nonneg (hr i).le (sq_nonneg _)))

lemma variance_pos {r a : I → ℝ} (hr : ∀ i, 0 < r i)
    (hne : ∃ i j, a i ≠ a j) :
    0 < mass r*(∑ i, r i*(a i)^2)-(∑ i, r i*a i)^2 := by
  rw [variance_identity (ne_of_gt (mass_pos hr))]
  apply mul_pos (mass_pos hr)
  apply Finset.sum_pos' (fun i _ => mul_nonneg (hr i).le (sq_nonneg _))
  obtain ⟨i,j,hij⟩ := hne
  by_cases hi : a i = (∑ j, r j*a j)/mass r
  · refine ⟨j,Finset.mem_univ _,mul_pos (hr j) (sq_pos_of_ne_zero ?_)⟩
    exact sub_ne_zero.2 (fun hj => hij (hi.trans hj.symm))
  · exact ⟨i,Finset.mem_univ _,mul_pos (hr i) (sq_pos_of_ne_zero (sub_ne_zero.2 hi))⟩

lemma slope_numerator_pos {r k : I → ℝ} {z : ℝ} (hr : ∀ i, 0 < r i)
    (hk : ∀ i, 0 < k i) (hz : 0 < z) (hne : ∃ i j, k i ≠ k j) :
    0 < mass r*A2 r k z-(H1 r k z)^2 := by
  have hv := variance_pos (a := fun i => 1/(z+k i)) hr (by
    obtain ⟨i,j,hij⟩ := hne
    refine ⟨i,j,?_⟩
    intro h
    have hd : z+k i = z+k j := by simpa only [one_div,inv_inj] using h
    exact hij (by linarith))
  simpa [A2,H1,div_pow,one_pow,mul_div_assoc,div_eq_mul_inv] using hv

def slope (r k : I → ℝ) (z : ℝ) : ℝ :=
  z*(mass r*A2 r k z-(H1 r k z)^2)/(H1 r k z*H2 r k z)

lemma H1_derivative {r k : I → ℝ} {z : ℝ} (hk : ∀ i, 0 < k i) (hz : 0 < z) :
    HasDerivAt (H1 r k) (-A2 r k z) z := by
  have hd : ∀ i ∈ (Finset.univ : Finset I),
      HasDerivAt (fun t => r i/(t+k i)) (-r i/(z+k i)^2) z := by
    intro i _
    convert (hasDerivAt_const z (r i)).div ((hasDerivAt_id z).add_const (k i))
      (ne_of_gt (add_pos hz (hk i))) using 1
    · ext t; rfl
    · simp
  change HasDerivAt (fun t => ∑ i, r i/(t+k i)) (-∑ i, r i/(z+k i)^2) z
  simpa only [neg_div,Finset.sum_neg_distrib] using HasDerivAt.fun_sum hd

lemma H2_derivative {r k : I → ℝ} {z : ℝ} (hk : ∀ i, 0 < k i) (hz : 0 < z) :
    HasDerivAt (H2 r k) (-B2 r k z) z := by
  have hd : ∀ i ∈ (Finset.univ : Finset I),
      HasDerivAt (fun t => r i*k i/(t+k i)) (-(r i*k i)/(z+k i)^2) z := by
    intro i _
    convert (hasDerivAt_const z (r i*k i)).div ((hasDerivAt_id z).add_const (k i))
      (ne_of_gt (add_pos hz (hk i))) using 1
    · ext t; rfl
    · simp
  change HasDerivAt (fun t => ∑ i, r i*k i/(t+k i)) (-∑ i, r i*k i/(z+k i)^2) z
  simpa only [neg_div,Finset.sum_neg_distrib] using HasDerivAt.fun_sum hd

lemma sigma_derivative {r k : I → ℝ} {β t : ℝ} (hr : ∀ i, 0 < r i)
    (hk : ∀ i, 0 < k i) : HasDerivAt (sigma r k β) (slope r k (Real.exp t)) t := by
  have he := Real.exp_pos t
  have h1 := ((H1_derivative hk he).comp t (Real.hasDerivAt_exp t)).log
    (ne_of_gt (H1_pos hr hk he))
  have h2 := ((H2_derivative hk he).comp t (Real.hasDerivAt_exp t)).log
    (ne_of_gt (H2_pos hr hk he))
  convert ((hasDerivAt_const t (Real.log β)).add h2).sub h1 using 1
  · rfl
  · dsimp [slope]
    rw [B2_identity hk he,H2_identity hk he]
    have h1ne := ne_of_gt (H1_pos hr hk he)
    have h2ne := ne_of_gt (H2_pos hr hk he)
    rw [H2_identity hk he] at h2ne
    field_simp [h1ne,h2ne]
    <;> ring

lemma slope_pos {r k : I → ℝ} {z : ℝ} (hr : ∀ i, 0 < r i)
    (hk : ∀ i, 0 < k i) (hz : 0 < z) (hne : ∃ i j, k i ≠ k j) :
    0 < slope r k z :=
  div_pos (mul_pos hz (slope_numerator_pos hr hk hz hne))
    (mul_pos (H1_pos hr hk hz) (H2_pos hr hk hz))

lemma slope_deficiency {r k : I → ℝ} {z : ℝ} (hr : ∀ i, 0 < r i)
    (hk : ∀ i, 0 < k i) (hz : 0 < z) :
    1-slope r k z = mass r*B2 r k z/(H1 r k z*H2 r k z) := by
  dsimp [slope]
  rw [B2_identity hk hz,H2_identity hk hz]
  have h1ne := ne_of_gt (H1_pos hr hk hz)
  have h2ne := ne_of_gt (H2_pos hr hk hz)
  rw [H2_identity hk hz] at h2ne
  field_simp [h1ne,h2ne]
  <;> ring

lemma H2_bounds {r k : I → ℝ} {z m M : ℝ} (hr : ∀ i, 0 < r i)
    (hk : ∀ i, 0 < k i) (hz : 0 < z) (hlo : ∀ i, m ≤ k i) (hhi : ∀ i, k i ≤ M) :
    m*H1 r k z ≤ H2 r k z ∧ H2 r k z ≤ M*H1 r k z := by
  constructor
  · unfold H1 H2
    rw [Finset.mul_sum]
    apply Finset.sum_le_sum
    intro i _
    have hp := div_pos (hr i) (add_pos hz (hk i))
    convert mul_le_mul_of_nonneg_right (hlo i) hp.le using 1 <;> ring
  · unfold H1 H2
    rw [Finset.mul_sum]
    apply Finset.sum_le_sum
    intro i _
    have hp := div_pos (hr i) (add_pos hz (hk i))
    convert mul_le_mul_of_nonneg_right (hhi i) hp.le using 1 <;> ring

lemma slope_upper {r k : I → ℝ} {z m M : ℝ} (hr : ∀ i, 0 < r i)
    (hk : ∀ i, 0 < k i) (hz : 0 < z) (hm : 0 < m) (hM : 0 < M)
    (hlo : ∀ i, m ≤ k i) (hhi : ∀ i, k i ≤ M) : slope r k z ≤ 1-m/M := by
  have h1 := H1_pos hr hk hz
  have h2 := H2_pos hr hk hz
  have hR := mass_pos hr
  have hv : (H1 r k z)^2 ≤ mass r*A2 r k z := by
    have h := variance_nonneg (a := fun i => 1/(z+k i)) hr
    simpa [A2,H1,div_pow,one_pow,mul_div_assoc,div_eq_mul_inv] using h
  have hB : m*A2 r k z ≤ B2 r k z := by
    unfold A2 B2
    rw [Finset.mul_sum]
    apply Finset.sum_le_sum
    intro i _
    have hp : 0 ≤ r i/(z+k i)^2 := (div_pos (hr i) (sq_pos_of_pos (add_pos hz (hk i)))).le
    convert mul_le_mul_of_nonneg_right (hlo i) hp using 1 <;> ring
  have hD : H1 r k z*H2 r k z ≤ M*(H1 r k z)^2 := by
    have hh := mul_le_mul_of_nonneg_left (H2_bounds hr hk hz hlo hhi).2 h1.le
    nlinarith
  have hN : m*(H1 r k z)^2 ≤ mass r*B2 r k z := by
    have hh := mul_le_mul_of_nonneg_left hv hm.le
    have hj := mul_le_mul_of_nonneg_left hB hR.le
    nlinarith
  have hcross : m*(H1 r k z*H2 r k z) ≤ M*(mass r*B2 r k z) := by
    have ha := mul_le_mul_of_nonneg_left hD hm.le
    have hb := mul_le_mul_of_nonneg_left hN hM.le
    nlinarith
  have hdiv : m/M ≤ mass r*B2 r k z/(H1 r k z*H2 r k z) :=
    (div_le_div_iff₀ hM (mul_pos h1 h2)).2 (by simpa [mul_comm] using hcross)
  rw [←slope_deficiency hr hk hz] at hdiv
  linarith

lemma sigma_bounds {r k : I → ℝ} {β t m M : ℝ} (hr : ∀ i, 0 < r i)
    (hk : ∀ i, 0 < k i) (hm : 0 < m)
    (hlo : ∀ i, m ≤ k i) (hhi : ∀ i, k i ≤ M) :
    Real.log β+Real.log m ≤ sigma r k β t ∧
      sigma r k β t ≤ Real.log β+Real.log M := by
  have h1 := H1_pos hr hk (Real.exp_pos t)
  have h2 := H2_pos hr hk (Real.exp_pos t)
  have hB := H2_bounds hr hk (Real.exp_pos t) hlo hhi
  have hdivlo : m ≤ H2 r k (Real.exp t)/H1 r k (Real.exp t) := (le_div_iff₀ h1).2 hB.1
  have hdivhi : H2 r k (Real.exp t)/H1 r k (Real.exp t) ≤ M := (div_le_iff₀ h1).2 hB.2
  have hloglo := Real.log_le_log hm hdivlo
  have hloghi := Real.log_le_log (div_pos h2 h1) hdivhi
  rw [Real.log_div (ne_of_gt h2) (ne_of_gt h1)] at hloglo hloghi
  dsimp [sigma]
  constructor <;> linarith

theorem sigma_orbit_converges {r k : I → ℝ} {β m M : ℝ} {x : ℕ → ℝ}
    (hr : ∀ i, 0 < r i) (hk : ∀ i, 0 < k i) (hne : ∃ i j, k i ≠ k j)
    (hm : 0 < m) (hmM : m < M)
    (hlo : ∀ i, m ≤ k i) (hhi : ∀ i, k i ≤ M)
    (hrec : ∀ n, x (n+2) = sigma r k β (2*x (n+1)-x n)) :
    ∃ s, sigma r k β s = s ∧ Tendsto x atTop (𝓝 s) := by
  have hM : 0 < M := hm.trans hmM
  have hd : Differentiable ℝ (sigma r k β) := fun t => (sigma_derivative hr hk).differentiableAt
  have hderiv : ∀ t, deriv (sigma r k β) t ≤ 1-m/M := by
    intro t
    rw [(sigma_derivative hr hk).deriv]
    exact slope_upper hr hk (Real.exp_pos t) hm hM hlo hhi
  apply scalar_orbit_converges hd.continuous
    (strictMono_of_hasDerivAt_pos (fun _ => sigma_derivative hr hk)
      (fun t => slope_pos hr hk (Real.exp_pos t) hne))
    (show 0 < 1-m/M by have := (div_lt_one hM).2 hmM; linarith)
    (show 1-m/M < 1 by have := div_pos hm hM; linarith)
    (fun a b hab => image_sub_le_mul_sub_of_deriv_le hd hderiv hab)
    (fun t => sigma_bounds hr hk hm hlo hhi) hrec

#print axioms sigma_orbit_converges
end
end BDRS.TwoColumn
