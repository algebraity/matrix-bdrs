import PowerMoments
import Mathlib.Analysis.SpecialFunctions.Log.Deriv

namespace BDRS.ConditionalMoments
noncomputable section
set_option maxHeartbeats 0
variable {J : Type*} [Fintype J] [Nonempty J]

lemma power_minor_derivatives {k a : J → ℝ} (hk : ∀ j,0<k j)
    {t : ℝ} (ht : 0<t) {p : ℕ} (hp : 1≤p) :
    HasDerivAt (fun u => minor (powerMoment k a p u) 0)
      (-(p:ℝ)*(gap (powerMoment k a (p+1) t) 0+
        2*t*minor (powerMoment k a (p+1) t) 1)) t ∧
    HasDerivAt (fun u => minor (powerMoment k a p u) 1)
      (-(p:ℝ)*(gap (powerMoment k a (p+1) t) 1+
        2*t*minor (powerMoment k a (p+1) t) 2)) t := by
  let n : ℕ → ℝ := powerMoment k a (p+1) t
  have hmp : powerMoment k a p t=shift n t :=
    funext (fun j => powerMoment_relation (a:=a) hk ht p j)
  have h0 := powerMoment_derivative (a:=a) hk ht hp 0
  have h1 := powerMoment_derivative (a:=a) hk ht hp 1
  have h2 := powerMoment_derivative (a:=a) hk ht hp 2
  have h3 := powerMoment_derivative (a:=a) hk ht hp 3
  constructor
  · have hh := (h0.mul h2).sub (h1.pow 2)
    convert hh using 1
    · rfl
    · norm_num only [Nat.cast_ofNat,Nat.reduceAdd,Nat.reduceSub,pow_one]
      change -(p:ℝ)*(gap n 0+2*t*minor n 1)=
        (-(p:ℝ)*n 1)*powerMoment k a p t 2+
          powerMoment k a p t 0*(-(p:ℝ)*n 3)-
          2*powerMoment k a p t 1*(-(p:ℝ)*n 2)
      rw [hmp]
      exact (minor_derivative_algebra n (p:ℝ) t).1.symm
  · have hh := (h1.mul h3).sub (h2.pow 2)
    convert hh using 1
    · rfl
    · norm_num only [Nat.cast_ofNat,Nat.reduceAdd,Nat.reduceSub,pow_one]
      change -(p:ℝ)*(gap n 1+2*t*minor n 2)=
        (-(p:ℝ)*n 2)*powerMoment k a p t 3+
          powerMoment k a p t 1*(-(p:ℝ)*n 4)-
          2*powerMoment k a p t 2*(-(p:ℝ)*n 3)
      rw [hmp]
      exact (minor_derivative_algebra n (p:ℝ) t).2.symm

/-- The complete finite-measure derivative, with its SAME higher-denominator
Hankel determinant; no positivity hypothesis on an unrelated determinant. -/
theorem powerRatio_derivative {k a : J → ℝ} (hk : ∀ j,0<k j) (ha : ∀ j,0<a j)
    {t : ℝ} (ht : 0<t) {p : ℕ} (hp : 1≤p) (hrich : ∃ i j,k i≠k j) :
    HasDerivAt (powerRatio k a p)
      (-(p:ℝ)*powerMoment k a (p-1) t 1*hankel (powerMoment k a (p+1) t)/
        (minor (powerMoment k a p t) 0)^2) t := by
  obtain ⟨h0,h1⟩ := power_minor_derivatives (a:=a) hk ht hp
  have hD := power_minor_pos hk ha ht p hrich
  have hh := h1.div h0 (ne_of_gt hD)
  let n : ℕ → ℝ := powerMoment k a (p+1) t
  have hmp : powerMoment k a p t=shift n t :=
    funext (fun j => powerMoment_relation (a:=a) hk ht p j)
  have hid := quotient_numerator_identity n (p:ℝ) t
  have hbr := power_bracket_identity (a:=a) hk ht hp
  convert hh using 1
  · rfl
  · change -(p:ℝ)*powerMoment k a (p-1) t 1*hankel n/
        (minor (powerMoment k a p t) 0)^2=
      ((-(p:ℝ)*(gap n 1+2*t*minor n 2))*minor (powerMoment k a p t) 0-
        minor (powerMoment k a p t) 1*(-(p:ℝ)*(gap n 0+2*t*minor n 1)))/
        (minor (powerMoment k a p t) 0)^2
    rw [hmp,hid]
    change -(p:ℝ)*powerMoment k a (p-1) t 1*hankel n/(minor (shift n t) 0)^2=
      -(p:ℝ)*hankel n*(n 1+2*t*n 2+t^2*n 3)/(minor (shift n t) 0)^2
    rw [←hbr]
    ring

lemma powerRatio_coefficient_nonpos {k a : J → ℝ} (hk : ∀ j,0<k j) (ha : ∀ j,0<a j)
    {t : ℝ} (ht : 0<t) {p : ℕ} (hp : 1≤p) :
    -(p:ℝ)*powerMoment k a (p-1) t 1*hankel (powerMoment k a (p+1) t)/
      (minor (powerMoment k a p t) 0)^2≤0 := by
  have hM := powerMoment_pos hk ha ht (p-1) 1
  have hH := power_hankel_nonneg hk ha ht (p+1)
  apply div_nonpos_of_nonpos_of_nonneg _ (sq_nonneg _)
  exact mul_nonpos_of_nonpos_of_nonneg (mul_nonpos_of_nonpos_of_nonneg
    (neg_nonpos.2 (Nat.cast_nonneg p)) hM.le) hH

lemma powerRatio_coefficient_neg {k a : J → ℝ} (hk : ∀ j,0<k j) (ha : ∀ j,0<a j)
    {t : ℝ} (ht : 0<t) {p : ℕ} (hp : 1≤p)
    (hrich : ∃ i j l,k i≠k j ∧ k i≠k l ∧ k j≠k l) :
    -(p:ℝ)*powerMoment k a (p-1) t 1*hankel (powerMoment k a (p+1) t)/
      (minor (powerMoment k a p t) 0)^2<0 := by
  obtain ⟨i,j,l,hij,hil,hjl⟩ := hrich
  have hD := power_minor_pos hk ha ht p ⟨i,j,hij⟩
  have hM := powerMoment_pos hk ha ht (p-1) 1
  have hH := power_hankel_pos hk ha ht (p+1) ⟨i,j,l,hij,hil,hjl⟩
  apply div_neg_of_neg_of_pos _ (sq_pos_of_pos hD)
  exact mul_neg_of_neg_of_pos (mul_neg_of_neg_of_pos
    (neg_neg_of_pos (by exact_mod_cast (by omega : 0<p))) hM) hH

theorem powerRatio_strict_antitone {k a : J → ℝ} (hk : ∀ j,0<k j) (ha : ∀ j,0<a j)
    {p : ℕ} (hp : 1≤p)
    (hrich : ∃ i j l,k i≠k j ∧ k i≠k l ∧ k j≠k l)
    {u v : ℝ} (hu : 0<u) (huv : u<v) : powerRatio k a p v<powerRatio k a p u := by
  obtain ⟨i,j,l,hij,hil,hjl⟩ := hrich
  let f : ℝ → ℝ := fun s => powerRatio k a p (Real.exp s)
  let d : ℝ → ℝ := fun s =>
    (-(p:ℝ)*powerMoment k a (p-1) (Real.exp s) 1*
        hankel (powerMoment k a (p+1) (Real.exp s))/
      (minor (powerMoment k a p (Real.exp s)) 0)^2)*Real.exp s
  have hder : ∀ s,HasDerivAt f (d s) s := fun s =>
    (powerRatio_derivative hk ha (Real.exp_pos s) hp ⟨i,j,hij⟩).comp s (Real.hasDerivAt_exp s)
  have hneg : ∀ s,d s<0 := fun s => mul_neg_of_neg_of_pos
    (powerRatio_coefficient_neg hk ha (Real.exp_pos s) hp ⟨i,j,l,hij,hil,hjl⟩) (Real.exp_pos s)
  have hh := (strictAnti_of_hasDerivAt_neg hder hneg) (Real.log_lt_log hu huv)
  simpa only [f,Real.exp_log hu,Real.exp_log (hu.trans huv)] using hh

#print axioms powerRatio_derivative
#print axioms powerRatio_strict_antitone
end
end BDRS.ConditionalMoments
