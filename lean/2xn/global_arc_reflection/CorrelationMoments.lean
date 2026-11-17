import CorrelationAlgebra
import GramMoments
import ArcCovarianceTools

namespace BDRS.GlobalArc.Correlation
open BDRS.ConditionalMoments
open scoped BigOperators
noncomputable section
set_option maxHeartbeats 0
variable {J : Type*} [Fintype J] [DecidableEq J]

def mobiusPull (sigma : ℝ) (q : J → ℝ) (j : J) : ℝ := q j/mobiusDen sigma (q j)
def transformedWeight (sigma : ℝ) (c q : J → ℝ) (j : J) : ℝ :=
  c j/mobiusDen sigma (q j)
def derivativeNumerator (c p q : J → ℝ) : ℝ :=
  covariance c q q*covariance c p (fun j=>(q j)^2)-
    covariance c p q*covariance c q (fun j=>(q j)^2)

lemma transformedWeight_pos {sigma : ℝ} {c q : J → ℝ}
    (hs : 0<sigma) (hc : ∀ j,0<c j) (hq0 : ∀ j,0≤q j) (hq1 : ∀ j,q j≤1) (j : J) :
    0<transformedWeight sigma c q j :=
  div_pos (hc j) (mobiusDen_pos hs (hq0 j) (hq1 j))

lemma moments_original (sigma : ℝ) (c q : J → ℝ) (n : ℕ)
    (hd : ∀ j,mobiusDen sigma (q j)≠0) :
    moment c q n=sigma*moment (transformedWeight sigma c q) q n-
      (sigma-1)*moment (transformedWeight sigma c q) q (n+1) := by
  unfold moment transformedWeight
  rw [Finset.mul_sum,Finset.mul_sum,←Finset.sum_sub_distrib]
  apply Finset.sum_congr rfl
  intro j _
  rw [pow_succ]
  field_simp [hd j]
  <;>unfold mobiusDen
  <;>ring

lemma pull_average_power (sigma : ℝ) (c q : J → ℝ) (n : ℕ) :
    average c (fun j=>mobiusPull sigma q j*(q j)^n)=
      moment (transformedWeight sigma c q) q (n+1) := by
  unfold average moment transformedWeight mobiusPull
  apply Finset.sum_congr rfl
  intro j _
  rw [pow_succ]
  ring

lemma transformed_mass {sigma : ℝ} {c q : J → ℝ} (hc : ∑ j,c j=1)
    (hd : ∀ j,mobiusDen sigma (q j)≠0) :
    sigma*moment (transformedWeight sigma c q) q 0-
      (sigma-1)*moment (transformedWeight sigma c q) q 1=1 := by
  have hm : moment c q 0=1 :=by simp [moment,hc]
  have hh:=moments_original sigma c q 0 hd
  rw [hm] at hh
  exact hh.symm

lemma covariance_powers (c q : J → ℝ) (r s : ℕ) :
    covariance c (fun j=>(q j)^r) (fun j=>(q j)^s)=
      moment c q (r+s)-moment c q r*moment c q s := by
  have hm : (∑ j,c j*(q j)^r*(q j)^s)=moment c q (r+s) :=by
    unfold moment
    apply Finset.sum_congr rfl
    intro j _
    rw [pow_add]
    ring
  unfold covariance
  rw [hm]
  rfl

lemma covariance_pull_power (sigma : ℝ) (c q : J → ℝ) (n : ℕ)
    (hd : ∀ j,mobiusDen sigma (q j)≠0) :
    covariance c (mobiusPull sigma q) (fun j=>(q j)^n)=
      moment (transformedWeight sigma c q) q (n+1)-
        moment (transformedWeight sigma c q) q 1*
          (sigma*moment (transformedWeight sigma c q) q n-
            (sigma-1)*moment (transformedWeight sigma c q) q (n+1)) := by
  have hp : (∑ j,c j*mobiusPull sigma q j*(q j)^n)=
      moment (transformedWeight sigma c q) q (n+1) :=by
    have hh:=pull_average_power sigma c q n
    convert hh using 1
    unfold average
    apply Finset.sum_congr rfl
    intro j _
    ring
  have hm : average c (mobiusPull sigma q)=moment (transformedWeight sigma c q) q 1 :=by
    simpa only [pow_zero,mul_one,zero_add] using pull_average_power sigma c q 0
  unfold covariance
  rw [hp,hm]
  change _-_*moment c q n=_
  rw [moments_original sigma c q n hd]

theorem covariance_minor_factor {sigma : ℝ} {c q : J → ℝ} (hc : ∑ j,c j=1)
    (hd : ∀ j,mobiusDen sigma (q j)≠0) :
    covariance c (mobiusPull sigma q) q=sigma*minor (moment (transformedWeight sigma c q) q) 0 := by
  have hh:=covariance_pull_power sigma c q 1 hd
  simp only [pow_one,Nat.reduceAdd] at hh
  rw [hh]
  exact covariance_minor_of_mass (transformed_mass hc hd)

theorem derivative_hankel_factor {sigma : ℝ} {c q : J → ℝ} (hc : ∑ j,c j=1)
    (hd : ∀ j,mobiusDen sigma (q j)≠0) :
    derivativeNumerator c (mobiusPull sigma q) q=
      sigma*(sigma-1)*hankel (moment (transformedWeight sigma c q) q) := by
  have hqq:=covariance_powers c q 1 1
  have hqq2:=covariance_powers c q 1 2
  have hpq:=covariance_pull_power sigma c q 1 hd
  have hpq2:=covariance_pull_power sigma c q 2 hd
  simp only [pow_one,Nat.reduceAdd] at hqq hqq2 hpq hpq2
  unfold derivativeNumerator
  rw [hqq,hqq2,hpq,hpq2]
  rw [moments_original sigma c q 1 hd,moments_original sigma c q 2 hd,
    moments_original sigma c q 3 hd]
  simpa only [pow_two] using correlation_hankel_of_mass (transformed_mass hc hd)

theorem covariance_pull_pos {sigma : ℝ} {c q : J → ℝ}
    (hs : 0<sigma) (hc : ∀ j,0<c j) (hcs : ∑ j,c j=1)
    (hq0 : ∀ j,0≤q j) (hq1 : ∀ j,q j≤1) (hrich : ∃ i j,q i≠q j) :
    0<covariance c (mobiusPull sigma q) q := by
  have hd : ∀ j,mobiusDen sigma (q j)≠0 :=fun j=>ne_of_gt (mobiusDen_pos hs (hq0 j) (hq1 j))
  rw [covariance_minor_factor hcs hd]
  exact mul_pos hs (minor_pos (transformedWeight_pos hs hc hq0 hq1) hrich)

theorem derivative_sign_nonneg {sigma : ℝ} {c q : J → ℝ}
    (hs : 0<sigma) (hc : ∀ j,0<c j) (hcs : ∑ j,c j=1)
    (hq0 : ∀ j,0≤q j) (hq1 : ∀ j,q j≤1) :
    0≤(sigma-1)*derivativeNumerator c (mobiusPull sigma q) q := by
  have hd : ∀ j,mobiusDen sigma (q j)≠0 :=fun j=>ne_of_gt (mobiusDen_pos hs (hq0 j) (hq1 j))
  rw [derivative_hankel_factor hcs hd]
  have hh:=hankel_nonneg (k:=q) (fun j=>(transformedWeight_pos hs hc hq0 hq1 j).le)
  have he : (sigma-1)*(sigma*(sigma-1)*hankel (moment (transformedWeight sigma c q) q))=
      sigma*(sigma-1)^2*hankel (moment (transformedWeight sigma c q) q) :=by ring
  rw [he]
  positivity

theorem derivative_sign_pos {sigma : ℝ} {c q : J → ℝ}
    (hs : 0<sigma) (hs1 : sigma≠1) (hc : ∀ j,0<c j) (hcs : ∑ j,c j=1)
    (hq0 : ∀ j,0≤q j) (hq1 : ∀ j,q j≤1)
    (hrich : ∃ i j k,q i≠q j ∧ q i≠q k ∧ q j≠q k) :
    0<(sigma-1)*derivativeNumerator c (mobiusPull sigma q) q := by
  have hd : ∀ j,mobiusDen sigma (q j)≠0 :=fun j=>ne_of_gt (mobiusDen_pos hs (hq0 j) (hq1 j))
  rw [derivative_hankel_factor hcs hd]
  have hh:=hankel_pos (transformedWeight_pos hs hc hq0 hq1) hrich
  have he : (sigma-1)*(sigma*(sigma-1)*hankel (moment (transformedWeight sigma c q) q))=
      sigma*(sigma-1)^2*hankel (moment (transformedWeight sigma c q) q) :=by ring
  rw [he]
  exact mul_pos (mul_pos hs (sq_pos_of_ne_zero (sub_ne_zero.2 hs1))) hh

#print axioms covariance_minor_factor
#print axioms derivative_hankel_factor
#print axioms covariance_pull_pos
#print axioms derivative_sign_nonneg
#print axioms derivative_sign_pos
end
end BDRS.GlobalArc.Correlation
