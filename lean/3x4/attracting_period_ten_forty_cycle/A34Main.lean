import A34Attract
import A34Realize

/-! # A positive 3×4 BDRS input with an attracting cycle of least period `10^40` -/

namespace BDRS.A34
noncomputable section
open BDRS.Cycle BDRS.ProjectiveReduction BDRS.ProjectiveCycle Filter Matrix
attribute [local irreducible] U

lemma lam_pos : 0 < lamR := by
  have h := mem_lam.1; have : (0 : ℤ) < lamIv.lo := by decide +kernel
  have h0 : (0 : ℝ) < lamIv.lo := by exact_mod_cast this
  nlinarith [Ur_pos]

lemma chart_unchart (σ : E4) : chartR (unchartR σ) = σ := by
  have h1 := lam_pos.ne'; have h2 := hR_pos.ne'
  funext k; fin_cases k <;> simp [chartR, unchartR] <;> field_simp

lemma mem_lt {a b : Iv} {x y : ℝ} (hx : Mem a x) (hy : Mem b y) (h : a.hi < b.lo) : x < y := by
  have hU := Ur_pos
  have : (a.hi : ℝ) < b.lo := by exact_mod_cast h
  have := hx.2; have := hy.1
  exact lt_of_mul_lt_mul_right (by linarith) hU.le

set_option maxRecDepth 100000 in
lemma chk_ok : BxE0.ok = true ∧ BxE1.ok = true ∧ BxE83.ok = true ∧
    (BxE0.get 0).v.hi < (BxE1.get 0).v.lo ∧ (BxE83.get 0).v.hi < (BxE0.get 0).v.lo := by
  decide +kernel

set_option maxRecDepth 10000 in
lemma period_val : period = 10 ^ 40 := by unfold period; norm_num

section
variable {us : V4} (hbox : ∀ h, |us h - c0 h| ≤ Rr) (hfix : Ret us = us)
include hbox hfix

lemma orb_period : stepR^[period] (chartR us) = chartR us := by
  have : unchartR (orb period us) = us := hfix
  have := congrArg chartR this
  rwa [chart_unchart] at this

lemma not_periodic_fifth : stepR^[period / 5] (chartR us) ≠ chartR us := by
  intro h
  have hb := box_of hbox
  obtain ⟨o0, o1, -, d1, -⟩ := chk_ok
  have m0 := (dmem_get_ok o0 (BxAt0 us hb) 0).1
  have m1 := (dmem_get_ok o1 (BxAt1 us hb) 0).1
  have hp : period / 5 = 2000000000000000000000000000000000000000 := by rw [period_val]; norm_num
  have e : orb 2000000000000000000000000000000000000000 us = orb 0 us := by
    unfold orb; rw [← hp, h]; rfl
  have := mem_lt m0 m1 d1
  rw [e] at this
  exact lt_irrefl _ this

lemma not_periodic_half : stepR^[period / 2] (chartR us) ≠ chartR us := by
  intro h
  have hb := box_of hbox
  obtain ⟨o0, -, o83, -, d83⟩ := chk_ok
  have m0 := (dmem_get_ok o0 (BxAt0 us hb) 0).1
  have m83 := (dmem_get_ok o83 (BxAt83 us hb) 0).1
  have hp : period / 2 = 5000000000000000000000000000000000000000 := by rw [period_val]; norm_num
  have e : orb 5000000000000000000000000000000000000000 us = orb 0 us := by
    unfold orb; rw [← hp, h]; rfl
  have := mem_lt m83 m0 d83
  rw [e] at this
  exact lt_irrefl _ this

/-- The reduced orbit has least period exactly `10^40`. -/
theorem minimalPeriod_eq : Function.minimalPeriod stepR (chartR us) = period := by
  have hper : Function.IsPeriodicPt stepR period (chartR us) := orb_period hbox hfix
  have hP : 0 < period := by rw [period_val]; positivity
  set d := Function.minimalPeriod stepR (chartR us)
  have hd : d ∣ period := hper.minimalPeriod_dvd
  have hd0 : 0 < d := hper.minimalPeriod_pos hP
  by_contra hne
  obtain ⟨k, hk⟩ := hd
  have hk1 : k ≠ 1 := by rintro rfl; exact hne (by rw [hk, mul_one])
  obtain ⟨q, hq, hqk⟩ := Nat.exists_prime_and_dvd hk1
  have hqP : q ∣ 2 ^ 40 * 5 ^ 40 := by
    have : q ∣ period := hk ▸ dvd_mul_of_dvd_right hqk d
    rwa [period_val, show (10 : ℕ) ^ 40 = 2 ^ 40 * 5 ^ 40 by norm_num] at this
  have hq25 : q = 2 ∨ q = 5 := by
    rcases (Nat.Prime.dvd_mul hq).1 hqP with h | h
    · left; exact (Nat.prime_dvd_prime_iff_eq hq Nat.prime_two).1 (hq.dvd_of_dvd_pow h)
    · right; exact (Nat.prime_dvd_prime_iff_eq hq (by norm_num)).1 (hq.dvd_of_dvd_pow h)
  obtain ⟨k', hk'⟩ := hqk
  have hdiv : d ∣ period / q := by
    refine ⟨k', ?_⟩
    rw [hk, hk', Nat.mul_div_assoc _ ?_]
    · rw [Nat.mul_div_cancel_left _ hq.pos]
    · exact dvd_mul_right q k'
  have hpq : Function.IsPeriodicPt stepR (period / q) (chartR us) :=
    (Function.isPeriodicPt_minimalPeriod stepR (chartR us)).trans_dvd hdiv
  rcases hq25 with rfl | rfl
  · exact not_periodic_half hbox hfix hpq
  · exact not_periodic_fifth hbox hfix hpq
end

lemma sOf_injective : Function.Injective sOf := by
  intro σ τ h
  have h1 := qcol_inj (by simp [xOf]) (by simp [xOf]) (congrArg Prod.fst h)
  have h2 := qcol_inj (by simp [xOf, vOf]) (by simp [xOf, vOf]) (congrArg Prod.snd h)
  funext k
  have a0 := congrFun h1 0; have a1 := congrFun h1 1
  have b0 := congrFun h2 0; have b1 := congrFun h2 1
  simp [xOf, vOf] at a0 a1 b0 b1
  fin_cases k
  · exact a0
  · exact a1
  · show σ 2 = τ 2; linarith
  · show σ 3 = τ 3; linarith

lemma periodN_pos : 0 < period := by rw [period_val]; positivity

section
variable {us : V4} (hbox : ∀ h, |us h - c0 h| ≤ Rr) (hfix : Ret us = us)
include hbox hfix

lemma ret_state : (positiveStateStep Kmat rR cR 3)^[period] (sOf (chartR us)) = sOf (chartR us) := by
  rw [iterate_conj, orb_period hbox hfix]

lemma nonfixed_state : positiveStateStep Kmat rR cR 3 (sOf (chartR us)) ≠ sOf (chartR us) := by
  intro h
  have h1 : stepR (chartR us) = chartR us := by
    apply sOf_injective; rw [← step_conj]; exact h
  exact not_periodic_fifth hbox hfix (Function.iterate_fixed h1 _)

lemma bdrs_realized :
    let M : Fin 3 → Fin 4 → ℝ := fun i j => Kmat i j * (sOf (chartR us)).1 j
    let v : Fin 4 → ℝ := fun j => (sOf (chartR us)).1 j / (sOf (chartR us)).2 j
    (∀ i j, 0 < M i j) ∧ (∀ j, 0 < v j) ∧
      (∀ n, ((bdrsStep rR cR)^[n+period+1] (M,v)).1 = ((bdrsStep rR cR)^[n+1] (M,v)).1) ∧
      ¬ ∃ L : Fin 3 → Fin 4 → ℝ, Tendsto (fun n => ((bdrsStep rR cR)^[n] (M,v)).1) atTop (nhds L) :=
  normalized_state_root_realization 3 Kmat_pos rR_pos cR_pos (sOf_pos _).1 (sOf_pos _).2 (sOf_norm _).1
    (sOf_norm _).2 periodN_pos (ret_state hbox hfix) (nonfixed_state hbox hfix)

lemma bdrs_least_period (d : ℕ) (hd : 0 < d)
    (hper : ∀ n, ((bdrsStep rR cR)^[n+d+1]
        (fun i j => Kmat i j * (sOf (chartR us)).1 j,
         fun j => (sOf (chartR us)).1 j / (sOf (chartR us)).2 j)).1 =
      ((bdrsStep rR cR)^[n+1]
        (fun i j => Kmat i j * (sOf (chartR us)).1 j,
         fun j => (sOf (chartR us)).1 j / (sOf (chartR us)).2 j)).1) : period ≤ d := by
  have h1 := (normalized_state_period_iff 3 Kmat_pos rR_pos cR_pos (sOf_pos (chartR us)).1
    (sOf_pos _).2 (sOf_norm _).1 (sOf_norm _).2 periodN_pos (ret_state hbox hfix) d).1 hper
  rw [iterate_conj] at h1
  have h2 : Function.IsPeriodicPt stepR d (chartR us) := sOf_injective h1
  have := h2.minimalPeriod_dvd
  rw [minimalPeriod_eq hbox hfix] at this
  exact Nat.le_of_dvd hd this
end

/-- **Main theorem.** For the explicit strictly positive 3×4 kernel `Kmat = [I | 1]` (zeros replaced
by `exp(-50000/h)`) and the explicit positive marginals `rR`, `cR` (each summing to one), there is
a BDRS start `(M, v)`, with `M` a positive column scaling of `Kmat`, whose matrix sequence is
periodic with least period `10^40` and does not converge. The cycle is attracting: the start is
read off a fixed point `us` of the `10^40`-step return map `Ret` of the reduced BDRS state; the
basin of `us` contains an explicit ellipsoid around the certified center `c0`; and the
derivative of `Ret` at `us` is conjugate (by the explicit frame `AR`) to a matrix contracting the
Euclidean norm by `fmb + feb < 1` at every power. -/
theorem three_by_four_attracting_cycle :
    ∃ (us : V4) (J : Matrix (Fin 4) (Fin 4) ℝ),
      let M : Fin 3 → Fin 4 → ℝ := fun i j => Kmat i j * (sOf (chartR us)).1 j
      let v : Fin 4 → ℝ := fun j => (sOf (chartR us)).1 j / (sOf (chartR us)).2 j
      (∀ i j, 0 < M i j) ∧ (∀ j, 0 < v j) ∧ (∀ i, 0 < rR i) ∧ (∀ j, 0 < cR j) ∧
      (∑ i, rR i = 1) ∧ (∑ j, cR j = 1) ∧
      (∀ n, ((bdrsStep rR cR)^[n+period+1] (M,v)).1 = ((bdrsStep rR cR)^[n+1] (M,v)).1) ∧
      (∀ d, 0 < d → (∀ n, ((bdrsStep rR cR)^[n+d+1] (M,v)).1 = ((bdrsStep rR cR)^[n+1] (M,v)).1) →
        period ≤ d) ∧
      (¬ ∃ L : Fin 3 → Fin 4 → ℝ, Tendsto (fun n => ((bdrsStep rR cR)^[n] (M,v)).1) atTop (nhds L)) ∧
      Ret us = us ∧ eN (AiR *ᵥ (us - c0)) < frho ∧
      (∀ u, eN (AiR *ᵥ (u - c0)) ≤ frho → Tendsto (fun j => Ret^[j] u) atTop (nhds us)) ∧
      HasFDerivAt Ret (mvL J) us ∧ (fmb : ℝ) + feb < 1 ∧
      ∀ j : ℕ, ∀ x, eN (((AiR * J * AR) ^ j) *ᵥ x) ≤ ((fmb : ℝ) + feb) ^ j * eN x := by
  obtain ⟨us, hbox, hfix, hin, hbasin, J, hJ, hrate⟩ := ret_attracting
  obtain ⟨h1, h2, h3, h4⟩ := bdrs_realized hbox hfix
  exact ⟨us, J, h1, h2, rR_pos, cR_pos, rR_sum, cR_sum, h3, fun d hd hper =>
    bdrs_least_period hbox hfix d hd hper, h4, hfix, hin, hbasin, hJ,
    by exact_mod_cast frame_rat.2.2.2.2.1, hrate⟩

#print axioms three_by_four_attracting_cycle

end
end BDRS.A34
