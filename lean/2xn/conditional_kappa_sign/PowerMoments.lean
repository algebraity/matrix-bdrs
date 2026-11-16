import GramMoments
import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Analysis.Calculus.Deriv.Inv
import Mathlib.Analysis.Calculus.Deriv.Pow

namespace BDRS.ConditionalMoments
open scoped BigOperators
noncomputable section
set_option maxHeartbeats 0
variable {J : Type*} [Fintype J] [Nonempty J]

def powerWeight (k a : J → ℝ) (p : ℕ) (t : ℝ) (j : J) : ℝ :=
  a j/(1+k j*t)^p
def powerMoment (k a : J → ℝ) (p : ℕ) (t : ℝ) : ℕ → ℝ :=
  moment (powerWeight k a p t) k
def powerRatio (k a : J → ℝ) (p : ℕ) (t : ℝ) : ℝ :=
  minor (powerMoment k a p t) 1/minor (powerMoment k a p t) 0

lemma powerWeight_pos {k a : J → ℝ} (hk : ∀ j,0<k j) (ha : ∀ j,0<a j)
    {t : ℝ} (ht : 0<t) (p : ℕ) (j : J) : 0<powerWeight k a p t j := by
  unfold powerWeight
  exact div_pos (ha j) (pow_pos (by nlinarith [mul_pos (hk j) ht]) p)

lemma powerMoment_pos {k a : J → ℝ} (hk : ∀ j,0<k j) (ha : ∀ j,0<a j)
    {t : ℝ} (ht : 0<t) (p n : ℕ) : 0<powerMoment k a p t n := by
  apply Finset.sum_pos _ Finset.univ_nonempty
  intro j _
  exact mul_pos (powerWeight_pos hk ha ht p j) (pow_pos (hk j) n)

lemma powerMoment_relation {k a : J → ℝ} (hk : ∀ j,0<k j) {t : ℝ} (ht : 0<t)
    (p n : ℕ) : powerMoment k a p t n=
      powerMoment k a (p+1) t n+t*powerMoment k a (p+1) t (n+1) := by
  unfold powerMoment moment
  rw [Finset.mul_sum,←Finset.sum_add_distrib]
  apply Finset.sum_congr rfl
  intro j _
  have hd : 1+k j*t≠0 := ne_of_gt (by nlinarith [mul_pos (hk j) ht])
  unfold powerWeight
  simp only [pow_succ]
  field_simp [hd,pow_ne_zero p hd]
  <;> ring

lemma powerMoment_succ_derivative {k a : J → ℝ} (hk : ∀ j,0<k j)
    {t : ℝ} (ht : 0<t) (p n : ℕ) :
    HasDerivAt (fun u => powerMoment k a (p+1) u n)
      (-(p+1:ℝ)*powerMoment k a (p+2) t (n+1)) t := by
  have hterm : ∀ j ∈ (Finset.univ : Finset J),
      HasDerivAt (fun u => a j/(1+k j*u)^(p+1)*(k j)^n)
        (-(p+1:ℝ)*(a j/(1+k j*t)^(p+2)*(k j)^(n+1))) t := by
    intro j _
    have hd : 1+k j*t≠0 := ne_of_gt (by nlinarith [mul_pos (hk j) ht])
    have hh := ((hasDerivAt_const t (a j)).div
      ((((hasDerivAt_id t).const_mul (k j)).const_add 1).pow (p+1))
        (pow_ne_zero (p+1) hd)).mul_const ((k j)^n)
    simp only [Pi.pow_apply,Pi.div_apply,id_eq] at hh
    convert hh using 1
    simp only [id_eq,Nat.add_sub_cancel,one_mul,zero_mul,zero_sub]
    simp only [pow_succ]
    field_simp [hd,pow_ne_zero p hd]
    <;> push_cast <;> ring
  convert HasDerivAt.fun_sum hterm using 1
  · rfl
  · unfold powerMoment moment powerWeight
    rw [Finset.mul_sum]

theorem powerMoment_derivative {k a : J → ℝ} (hk : ∀ j,0<k j)
    {t : ℝ} (ht : 0<t) {p : ℕ} (hp : 1≤p) (n : ℕ) :
    HasDerivAt (fun u => powerMoment k a p u n)
      (-(p:ℝ)*powerMoment k a (p+1) t (n+1)) t := by
  cases p with
  | zero => omega
  | succ p =>
    simpa only [Nat.succ_eq_add_one,Nat.cast_add,Nat.cast_one] using
      powerMoment_succ_derivative (a:=a) hk ht p n

lemma power_bracket_identity {k a : J → ℝ} (hk : ∀ j,0<k j)
    {t : ℝ} (ht : 0<t) {p : ℕ} (hp : 1≤p) :
    powerMoment k a (p+1) t 1+2*t*powerMoment k a (p+1) t 2+
      t^2*powerMoment k a (p+1) t 3=powerMoment k a (p-1) t 1 := by
  have h0 := powerMoment_relation (a:=a) hk ht (p-1) 1
  rw [Nat.sub_add_cancel hp] at h0
  have h1 := powerMoment_relation (a:=a) hk ht p 1
  have h2 := powerMoment_relation (a:=a) hk ht p 2
  calc
    _ = (powerMoment k a (p+1) t 1+t*powerMoment k a (p+1) t 2)+
        t*(powerMoment k a (p+1) t 2+t*powerMoment k a (p+1) t 3) := by ring
    _ = powerMoment k a p t 1+t*powerMoment k a p t 2 := by rw [←h1,←h2]
    _ = _ := h0.symm

theorem power_minor_pos {k a : J → ℝ} (hk : ∀ j,0<k j) (ha : ∀ j,0<a j)
    {t : ℝ} (ht : 0<t) (p : ℕ) (hrich : ∃ i j,k i≠k j) :
    0<minor (powerMoment k a p t) 0 := by
  classical
  exact minor_pos (powerWeight_pos hk ha ht p) hrich

theorem power_hankel_nonneg {k a : J → ℝ} (hk : ∀ j,0<k j) (ha : ∀ j,0<a j)
    {t : ℝ} (ht : 0<t) (p : ℕ) : 0≤hankel (powerMoment k a p t) := by
  classical
  exact hankel_nonneg (fun j => (powerWeight_pos hk ha ht p j).le)

theorem power_hankel_pos {k a : J → ℝ} (hk : ∀ j,0<k j) (ha : ∀ j,0<a j)
    {t : ℝ} (ht : 0<t) (p : ℕ)
    (hrich : ∃ i j l,k i≠k j ∧ k i≠k l ∧ k j≠k l) :
    0<hankel (powerMoment k a p t) := by
  classical
  exact hankel_pos (powerWeight_pos hk ha ht p) hrich

#print axioms powerMoment_derivative
#print axioms power_bracket_identity
#print axioms power_hankel_pos
end
end BDRS.ConditionalMoments
