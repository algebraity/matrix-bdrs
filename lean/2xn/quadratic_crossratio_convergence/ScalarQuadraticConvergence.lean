import PairContraction
import TwoRowDiagonal

namespace BDRS.TwoRow.Quadratic
open BDRS.TwoRow Filter
open scoped Topology
noncomputable section
set_option maxHeartbeats 0
variable {J : Type*} [Fintype J] [Nonempty J]

/-- The explicit geometric energy bound for every positive exact scalar history. -/
theorem scalar_log_energy_bound {k c : J → ℝ} {rho s : ℝ} {x : ℕ → ℝ}
    (hk : ∀ j,0<k j) (hc : ∀ j,0<c j) (hrho : 0<rho)
    (hspread : ∀ i j,k i≤(26/5:ℝ)^2*k j)
    (hs : 0<s) (hfix : scalarMap k c rho s s=s) (hx : ∀ n,0<x n)
    (hrec : ∀ n,x (n+2)=scalarMap k c rho (x (n+1)) (x n)) :
    ∀ n,energy (Real.log (x (n+1))-Real.log s) (Real.log (x n)-Real.log s)≤
      (99/100:ℝ)^n*energy (Real.log (x 1)-Real.log s) (Real.log (x 0)-Real.log s) := by
  have hfixed : logMap k c rho (Real.log s) (Real.log s)=Real.log s := by
    unfold logMap
    rw [Real.exp_log hs,hfix]
  intro n
  induction n with
  | zero => simp
  | succ n ih =>
    have hC : logMap k c rho (Real.log (x (n+1))) (Real.log (x n))=
        Real.log (x (n+2)) := by
      unfold logMap
      rw [Real.exp_log (hx (n+1)),Real.exp_log (hx n),←hrec n]
    have hh := pair_energy_contraction hk hc hrho hspread
      (Real.log (x (n+1))) (Real.log (x n)) (Real.log s) (Real.log s)
    rw [hC,hfixed] at hh
    change energy (Real.log (x (n+2))-Real.log s) (Real.log (x (n+1))-Real.log s)≤
      (99/100:ℝ)^(n+1)*energy (Real.log (x 1)-Real.log s) (Real.log (x 0)-Real.log s)
    calc
      _ ≤ (99/100:ℝ)*energy (Real.log (x (n+1))-Real.log s) (Real.log (x n)-Real.log s) := hh
      _ ≤ (99/100:ℝ)*((99/100:ℝ)^n*
          energy (Real.log (x 1)-Real.log s) (Real.log (x 0)-Real.log s)) :=
        mul_le_mul_of_nonneg_left ih (by norm_num)
      _ = _ := by rw [pow_succ]; ring

/-- No velocity or asymptotic-regularity hypothesis is needed on this contrast class. -/
theorem scalar_converges_under_contrast {k c : J → ℝ} {rho : ℝ} {x : ℕ → ℝ}
    (hk : ∀ j,0<k j) (hc : ∀ j,0<c j) (hrho : 0<rho)
    (hspread : ∀ i j,k i≤(26/5:ℝ)^2*k j) (hx : ∀ n,0<x n)
    (hrec : ∀ n,x (n+2)=scalarMap k c rho (x (n+1)) (x n)) :
    ∃ s : ℝ,0<s ∧ scalarMap k c rho s s=s ∧ Tendsto x atTop (𝓝 s) := by
  obtain ⟨s,hs,hfix,_,_⟩ := scalarMap_diagonal_squeeze hk hc hrho
  have hbound := scalar_log_energy_bound hk hc hrho hspread hs hfix hx hrec
  let E : ℕ → ℝ := fun n =>
    energy (Real.log (x (n+1))-Real.log s) (Real.log (x n)-Real.log s)
  have hE0 : ∀ n,0≤E n := fun n => energy_nonneg _ _
  have hpow : Tendsto (fun n : ℕ => (99/100:ℝ)^n*E 0) atTop (𝓝 0) := by
    simpa only [zero_mul] using
      (tendsto_pow_atTop_nhds_zero_of_lt_one
        (show (0:ℝ)≤99/100 by norm_num) (show (99/100:ℝ)<1 by norm_num)).mul_const (E 0)
  have hE : Tendsto E atTop (𝓝 0) :=
    squeeze_zero hE0 hbound hpow
  have hsq : Tendsto (fun n => (Real.log (x n)-Real.log s)^2) atTop (𝓝 0) := by
    apply squeeze_zero (fun n => sq_nonneg _) _ hE
    intro n
    have hh := energy_lower (Real.log (x (n+1))-Real.log s) (Real.log (x n)-Real.log s)
    have hn := sq_nonneg (Real.log (x (n+1))-Real.log s)
    change (Real.log (x n)-Real.log s)^2≤
      energy (Real.log (x (n+1))-Real.log s) (Real.log (x n)-Real.log s)
    linarith
  have habs : Tendsto (fun n => |Real.log (x n)-Real.log s|) atTop (𝓝 0) := by
    simpa only [Function.comp_def,Real.sqrt_sq_eq_abs,Real.sqrt_zero] using
      (Real.continuous_sqrt.tendsto 0).comp hsq
  have hdiff : Tendsto (fun n => Real.log (x n)-Real.log s) atTop (𝓝 0) :=
    tendsto_zero_iff_norm_tendsto_zero.2 (by simpa only [Real.norm_eq_abs] using habs)
  have hlogs : Tendsto (fun n => Real.log (x n)) atTop (𝓝 (Real.log s)) := by
    simpa only [sub_add_cancel,zero_add] using hdiff.add_const (Real.log s)
  have hexp := (Real.continuous_exp.tendsto (Real.log s)).comp hlogs
  have hfun : (fun n => Real.exp (Real.log (x n)))=x :=
    funext (fun n => Real.exp_log (hx n))
  refine ⟨s,hs,hfix,?_⟩
  simpa only [Function.comp_def,hfun,Real.exp_log hs] using hexp

#print axioms scalar_log_energy_bound
#print axioms scalar_converges_under_contrast
end
end BDRS.TwoRow.Quadratic
