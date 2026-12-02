import TraceCentered
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp

namespace BDRS.DiagonalTrace
open BDRS.ProducedPosterior
open scoped BigOperators Topology
noncomputable section
set_option maxHeartbeats 600000

lemma symmetric_exp_quadratic {x : ℝ} (hx : 0≤x) :
    2+x^2≤Real.exp x+Real.exp (-x) := by
  have hs : x/2≤Real.sinh (x/2) := Real.self_le_sinh_iff.2 (by linarith)
  have hn : 0≤Real.sinh (x/2) := by linarith
  have hm := mul_nonneg (sub_nonneg.2 hs) (show 0≤Real.sinh (x/2)+x/2 by linarith)
  have hc := Real.cosh_sq_sub_sinh_sq (x/2)
  have hd := Real.cosh_two_mul (x/2)
  rw [show 2*(x/2)=x by ring] at hd
  have he := Real.cosh_eq x
  nlinarith

lemma log_one_add_half {u : ℝ} (hu : 0≤u) (hu1 : u≤1) :
    u/2≤Real.log (1+u) := by
  have hd : 0<1+u := by linarith
  have hl := Real.one_sub_inv_le_log_of_pos hd
  have heq : 1-(1+u)⁻¹=u/(1+u) := by field_simp; ring
  rw [heq] at hl
  have hf : u/2≤u/(1+u) := by
    apply (le_div_iff₀ hd).2
    nlinarith [mul_nonneg hu (sub_nonneg.2 hu1)]
  exact hf.trans hl

/-- A positive three-mass scalar estimate retaining the full logarithmic gap. -/
lemma scalar_entropy_of_loggap {a b c gap : ℝ}
    (ha : 0<a) (hb : 0<b) (hc : 0<c) (hs : a+b+c=3)
    (hgap0 : 0<gap) (hgap1 : gap≤1) (hgap : gap≤Real.log a-Real.log b) :
    gap^2/24≤-(Real.log a+Real.log b+Real.log c)/3 := by
  let E := Real.exp gap
  let D := E+2+Real.exp (-gap)
  have hE : 0<E := Real.exp_pos _
  have hE1 : 1≤E := by simpa [E] using Real.exp_le_exp.2 hgap0.le
  have hD : 0<D := by dsimp [D]; positivity
  have hratio : E*b≤a := by
    have hh := Real.exp_le_exp.2 hgap
    have hh' : E≤a/b := by simpa [E,Real.exp_sub,Real.exp_log ha,Real.exp_log hb] using hh
    exact (le_div_iff₀ hb).1 hh'
  have hab : b≤a := by nlinarith [mul_nonneg (sub_nonneg.2 hE1) hb.le]
  have hEa : b≤E*a := by nlinarith [mul_nonneg (sub_nonneg.2 hE1) ha.le]
  have hp := mul_nonneg (sub_nonneg.2 hratio) (sub_nonneg.2 hEa)
  have hneg : Real.exp (-gap)=1/E := by simp [E,Real.exp_neg,one_div]
  have hidentity : E*(D*(a*b))=(E^2+2*E+1)*(a*b) := by
    dsimp [D]
    rw [hneg]
    field_simp [ne_of_gt hE]
    <;> ring
  have hpair : D*(a*b)≤(a+b)^2 := by
    apply (mul_le_mul_iff_right₀ hE).1
    rw [hidentity]
    nlinarith
  have hsos := mul_nonneg (sq_nonneg (a+b-2)) (show 0≤a+b+1 by linarith)
  have hcubic : (a+b)^2*c≤4 := by
    rw [show c=3-(a+b) by linarith]
    nlinarith
  have hprod : D*(a*b*c)≤4 := by
    have hh := mul_le_mul_of_nonneg_right hpair hc.le
    nlinarith
  have hbound : a*b*c≤4/D := (le_div_iff₀ hD).2 (by nlinarith)
  have hlog := Real.log_le_log (mul_pos (mul_pos ha hb) hc) hbound
  rw [Real.log_mul (ne_of_gt (mul_pos ha hb)) (ne_of_gt hc),
    Real.log_mul (ne_of_gt ha) (ne_of_gt hb),
    Real.log_div (by norm_num : (4:ℝ)≠0) (ne_of_gt hD)] at hlog
  have hquadratic := symmetric_exp_quadratic hgap0.le
  have hDlower : 1+gap^2/4≤D/4 := by dsimp [D,E]; nlinarith
  have hlogD := Real.log_le_log (show 0<1+gap^2/4 by positivity) hDlower
  rw [Real.log_div (ne_of_gt hD) (by norm_num : (4:ℝ)≠0)] at hlogD
  have hsmall := log_one_add_half (u:=gap^2/4) (by positivity) (by nlinarith)
  nlinarith

lemma entropy_of_loggap {nu : Index → ℝ} {gap : ℝ}
    (hnu : ∀ j,0<nu j) (hs : ∑ j,nu j=3) (hgap0 : 0<gap) (hgap1 : gap≤1)
    (i j : Index) (hgap : gap≤Real.log (nu i)-Real.log (nu j)) :
    gap^2/24≤uniformKL nu := by
  rw [uniformKL_formula hnu]
  have hsum : nu 0+nu 1+nu 2=3 := by simpa only [Fin.sum_univ_three] using hs
  simp only [Fin.sum_univ_three]
  fin_cases i <;> fin_cases j
  all_goals first
    | (have hbad : gap≤0 := by simpa using hgap
       linarith)
    | (have hh := scalar_entropy_of_loggap (hnu 0) (hnu 1) (hnu 2) hsum hgap0 hgap1 hgap
       nlinarith)
    | (have hh := scalar_entropy_of_loggap (hnu 0) (hnu 2) (hnu 1) (by linarith) hgap0 hgap1 hgap
       nlinarith)
    | (have hh := scalar_entropy_of_loggap (hnu 1) (hnu 0) (hnu 2) (by linarith) hgap0 hgap1 hgap
       nlinarith)
    | (have hh := scalar_entropy_of_loggap (hnu 1) (hnu 2) (hnu 0) (by linarith) hgap0 hgap1 hgap
       nlinarith)
    | (have hh := scalar_entropy_of_loggap (hnu 2) (hnu 0) (hnu 1) (by linarith) hgap0 hgap1 hgap
       nlinarith)
    | (have hh := scalar_entropy_of_loggap (hnu 2) (hnu 1) (hnu 0) (by linarith) hgap0 hgap1 hgap
       nlinarith)

lemma centered_norm_of_gaps (x : Vec) {a : ℝ} (ha : 0≤a)
    (hgap : ∀ i j,x i-x j≤a) : ‖centered x‖≤Real.sqrt 3*a := by
  apply norm_le_sqrt_three ha
  intro i
  have hu := Finset.sum_le_sum (s:=Finset.univ) (fun j _ => hgap i j)
  have hl := Finset.sum_le_sum (s:=Finset.univ) (fun j _ => hgap j i)
  have hu' : 3*x i-(∑ j,x j)≤3*a := by simpa [Finset.sum_sub_distrib] using hu
  have hl' : (∑ j,x j)-3*x i≤3*a := by simpa [Finset.sum_sub_distrib] using hl
  change |x i-mean x|≤a
  unfold mean
  exact abs_le.2 ⟨by linarith,by linarith⟩

lemma exists_loggap_of_force {nu : Index → ℝ} {d : ℝ}
    (hd : 0<d) (hforce : d<‖centeredLog nu‖) :
    ∃ i j,d/Real.sqrt 3<Real.log (nu i)-Real.log (nu j) := by
  by_contra hh
  push Not at hh
  have hroot : 0<Real.sqrt (3:ℝ) := Real.sqrt_pos.2 (by norm_num)
  have hn := centered_norm_of_gaps (rawLog nu) (show 0≤d/Real.sqrt 3 by positivity) hh
  have heq : Real.sqrt 3*(d/Real.sqrt 3)=d := by field_simp
  change ‖centeredLog nu‖≤Real.sqrt 3*(d/Real.sqrt 3) at hn
  rw [heq] at hn
  exact (not_lt_of_ge hn) hforce

/-- Every above-threshold actual force supplies the required entropy payment. -/
theorem entropy_floor_of_force {nu : Index → ℝ} {d : ℝ}
    (hnu : ∀ j,0<nu j) (hs : ∑ j,nu j=3) (hd : 0<d) (hd1 : d≤1/16)
    (hforce : d<‖centeredLog nu‖) : d^2/72≤uniformKL nu := by
  obtain ⟨i,j,hgap⟩ := exists_loggap_of_force hd hforce
  have hroot : 0<Real.sqrt (3:ℝ) := Real.sqrt_pos.2 (by norm_num)
  have hrootsq : (Real.sqrt (3:ℝ))^2=3 := Real.sq_sqrt (by norm_num)
  have hroot1 : 1≤Real.sqrt (3:ℝ) := by nlinarith
  have hg0 : 0<d/Real.sqrt 3 := div_pos hd hroot
  have hg1 : d/Real.sqrt 3≤1 := (div_le_iff₀ hroot).2 (by linarith)
  have hh := entropy_of_loggap hnu hs hg0 hg1 i j hgap.le
  have heq : (d/Real.sqrt 3)^2/24=d^2/72 := by rw [div_pow,hrootsq]; ring
  rwa [heq] at hh

#print axioms entropy_of_loggap
#print axioms exists_loggap_of_force
#print axioms entropy_floor_of_force
end
end BDRS.DiagonalTrace
