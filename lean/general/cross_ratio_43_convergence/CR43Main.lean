import CR43Tail
import GlobalConvergence

/-!
# Convergence for cross-ratios at most 43

Given the certified scalar inequality `ScalarIneq`, the normalized log iterates of BDRS converge
for every positive matrix whose cross-ratios are at most 43, and the original matrix iterates
converge to the diagonal scaling with the prescribed marginals.
-/

namespace BDRS.CR43
open BDRS.Cycle BDRS.Oscillation BDRS.PosteriorOverlap BDRS.ProjectiveReduction BDRS.MarginalOverlap
open Filter
open scoped BigOperators Topology
noncomputable section

variable {I J : Type*} [Fintype I] [Fintype J] [Nonempty I] [Nonempty J]
variable {K : I → J → ℝ} {r : I → ℝ} {c : J → ℝ}

lemma pmarg_eq_colDen (x : J → ℝ) (j : J) :
    pmarg K r x j = Real.exp (x j) * colDen K r (fun h => Real.exp (x h)) j := by
  unfold pmarg piv colDen
  rw [Finset.mul_sum]
  apply Finset.sum_congr rfl; intro i _
  simp only [rowSum, rowDen]
  ring

lemma logMap_eq_mlog (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i) (hc : ∀ j, 0 < c j)
    (y : J → ℝ) (j : J) : logMap K r c y j = mlog K r c y j := by
  have hcd := colDen_pos hK hr (fun h => Real.exp_pos (y h)) j
  unfold logMap mlog
  rw [pmarg_eq_colDen, Real.log_div (by positivity) (hc j).ne',
    Real.log_mul (Real.exp_pos _).ne' hcd.ne', Real.log_exp]
  ring

lemma mlog_continuous (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i) (hc : ∀ j, 0 < c j)
    (j : J) : Continuous fun y : J → ℝ => mlog K r c y j := by
  classical
  unfold mlog
  have hp : Continuous fun y : J → ℝ => pmarg K r y j :=
    (continuous_apply j).comp (pmarg_contDiff (r := r) hK).continuous
  exact (continuous_apply j).sub ((hp.div_const (c j)).log fun y =>
    (div_pos (pmarg_pos hK hr y j) (hc j)).ne')

lemma Kf_le_max {v : ℝ} (hv : |v| ≤ Lc) : Kf v ≤ Qc * Lc ^ 2 + Hc * Lc ^ 3 := by
  have h := abs_le.1 hv
  have hQ := Qc_pos; have hH := Hc_pos; have hL := Lc_pos
  unfold Kf
  have h2 : v ^ 2 ≤ Lc ^ 2 := by nlinarith
  have h3 : v ^ 3 ≤ Lc ^ 3 := by
    have : |v ^ 3| ≤ Lc ^ 3 := by rw [abs_pow]; exact pow_le_pow_left₀ (abs_nonneg _) hv 3
    exact (le_abs_self _).trans this
  nlinarith

/-- The core: the normalized log recurrence converges. -/
theorem core_converges (hS : ScalarIneq) (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i)
    (hrs : ∑ i, r i = 1) (hc : ∀ j, 0 < c j) (hcs : ∑ j, c j = 1)
    (hcross : ∀ i l j h, K i j * K l h ≤ 43 * (K i h * K l j)) (j0 : J) (x : ℕ → J → ℝ)
    (hx0 : ∀ n, x n j0 = 0)
    (hrec : ∀ n, x (n + 2) = fun j => logMap K r c (fun h => 2 * x (n + 1) h - x n h) j -
      logMap K r c (fun h => 2 * x (n + 1) h - x n h) j0) :
    ∃ s, Tendsto x atTop (𝓝 s) := by
  classical
  let y : ℕ → J → ℝ := fun n h => 2 * x (n + 1) h - x n h
  let v : ℕ → J → ℝ := fun n h => x (n + 1) h - x n h
  let a : ℕ → ℝ := fun n => osc (v n)
  have hm : ∀ n j, x (n + 2) j = mlog K r c (y n) j - mlog K r c (y n) j0 := by
    intro n j; rw [hrec n]; simp only [logMap_eq_mlog hK hr hc]; rfl
  -- The oscillation recursion.
  have hosc : ∀ n, theta (a (n + 2)) ≤ kappa * theta (2 * a (n + 1) + a n) := by
    intro n
    have h1 : a (n + 2) = osc (logMap K r c (y (n + 1)) - logMap K r c (y n)) := by
      apply osc_congr; intro j l
      have e1 : x (n + 2 + 1) = fun j => logMap K r c (y (n + 1)) j - logMap K r c (y (n + 1)) j0 :=
        hrec (n + 1)
      have e2 : x (n + 2) = fun j => logMap K r c (y n) j - logMap K r c (y n) j0 := hrec n
      simp only [v, Pi.sub_apply]
      rw [e1, e2]
      ring
    have h2 : y (n + 1) - y n = fun j => 2 * v (n + 1) j - v n j := by
      funext j; simp only [Pi.sub_apply, y, v]; ring
    have h3 := logMap_birkhoff (c := c) hK hr hcross (y (n + 1)) (y n)
    rw [h2] at h3
    rw [h1]
    exact h3.trans (mul_le_mul_of_nonneg_left (theta_mono (osc_inertial _ _)) kappa_pos.le)
  obtain ⟨N, hN⟩ := eventually_osc_le (fun n => osc_nonneg _) hosc
  -- Centered velocities.
  let mv : ℕ → ℝ := fun n => ∑ j, c j * v n j
  let vb : ℕ → J → ℝ := fun n j => v n j - mv n
  have hvb0 : ∀ n, ∑ j, c j * vb n j = 0 := by
    intro n; simp only [vb]
    rw [show ∑ j, c j * (v n j - mv n) = (∑ j, c j * v n j) - mv n * ∑ j, c j by
      rw [Finset.mul_sum, ← Finset.sum_sub_distrib]; apply Finset.sum_congr rfl; intro j _; ring, hcs]
    simp [mv]
  have hvbosc : ∀ n, osc (vb n) = a n := by
    intro n; apply osc_congr; intro j l; simp [vb]
  have hvbL : ∀ n ≥ N, osc (vb n) ≤ Lc := fun n hn => (hvbosc n).trans_le (hN n hn)
  have hvbabs : ∀ n ≥ N, ∀ j, |vb n j| ≤ Lc := fun n hn j =>
    (abs_le_osc_of_mean_zero hc hcs (hvb0 n) j).trans (hvbL n hn)
  -- The target point.
  obtain ⟨zc, _, hzc⟩ := pmarg_surj hK hr hrs j0 hc hcs
  let E : ℕ → ℝ := fun n => Pot K r c zc (y n) + ∑ j, c j * Kf (vb (n + 1) j)
  -- Relations between the produced quantities.
  have hR1 : ∀ n, ∃ d : ℝ, ∀ j, mlog K r c (y (n + 1)) j - mlog K r c (y n) j = vb (n + 2) j + d := by
    intro n
    refine ⟨mlog K r c (y (n + 1)) j0 - mlog K r c (y n) j0 + mv (n + 2), fun j => ?_⟩
    have e1 := hm (n + 1) j
    have e2 := hm n j
    simp only [vb, v]
    rw [show n + 2 + 1 = n + 1 + 2 by ring, e1, e2]; ring
  have hR2 : ∀ n j, pmarg K r (y (n + 1)) j =
      c j * Real.exp (vb (n + 1) j - vb (n + 2) j) / ∑ k, c k * Real.exp (vb (n + 1) k - vb (n + 2) k) := by
    intro n
    set A := ∑ k, c k * Real.exp (vb (n + 1) k - vb (n + 2) k)
    have hA : 0 < A := Finset.sum_pos (fun k _ => mul_pos (hc k) (Real.exp_pos _)) Finset.univ_nonempty
    set k0 := mlog K r c (y (n + 1)) j0 - mv (n + 1) + mv (n + 2)
    have hlog : ∀ j, pmarg K r (y (n + 1)) j = c j * Real.exp (vb (n + 1) j - vb (n + 2) j) * Real.exp (-k0) := by
      intro j
      have hp := pmarg_pos hK hr (y (n + 1)) j
      have hdef : mlog K r c (y (n + 1)) j = y (n + 1) j - Real.log (pmarg K r (y (n + 1)) j / c j) := rfl
      have hmj : x (n + 1 + 2) j = mlog K r c (y (n + 1)) j - mlog K r c (y (n + 1)) j0 := hm (n + 1) j
      have hy : y (n + 1) j = 2 * x (n + 2) j - x (n + 1) j := rfl
      have hv1 : vb (n + 1) j = x (n + 2) j - x (n + 1) j - mv (n + 1) := rfl
      have hv2 : vb (n + 2) j = x (n + 1 + 2) j - x (n + 2) j - mv (n + 2) := rfl
      have hl : Real.log (pmarg K r (y (n + 1)) j / c j) = (vb (n + 1) j - vb (n + 2) j) + -k0 := by
        simp only [k0]; linarith
      have h2 := Real.exp_log (div_pos hp (hc j))
      rw [hl, Real.exp_add, eq_div_iff (hc j).ne'] at h2
      rw [← h2]; ring
    have hsum : ∑ j, pmarg K r (y (n + 1)) j = 1 := pmarg_sum hK hrs _
    simp_rw [hlog] at hsum
    rw [← Finset.sum_mul] at hsum
    have hk : Real.exp (-k0) = 1 / A := by
      rw [eq_div_iff hA.ne']; linarith
    intro j
    rw [hlog j, hk]; ring
  -- The energy step on the tail.
  have hstep : ∀ n ≥ N,
      Real.log (1 + mu * (∑ j, c j * (vb (n + 1) j ^ 2 + vb (n + 2) j ^ 2)) /
        (Real.exp (beta * ∑ j, c j * (Kf (vb (n + 2) j) - Kf (vb (n + 1) j))) *
          ∑ j, c j * Real.exp (vb (n + 1) j - vb (n + 2) j))) ≤ beta * (E n - E (n + 1)) := by
    intro n hn
    set av := vb (n + 1)
    set bv := vb (n + 2)
    set A := ∑ j, c j * Real.exp (av j - bv j)
    set Bs := ∑ j, c j * Real.exp (av j - (1 + beta) * bv j)
    set T := beta * ∑ j, c j * (Kf (bv j) - Kf (av j))
    set δ := mu * ∑ j, c j * (av j ^ 2 + bv j ^ 2)
    have hA : 0 < A := Finset.sum_pos (fun k _ => mul_pos (hc k) (Real.exp_pos _)) Finset.univ_nonempty
    have hBs : 0 < Bs := Finset.sum_pos (fun k _ => mul_pos (hc k) (Real.exp_pos _)) Finset.univ_nonempty
    have hδ : 0 ≤ δ := by
      have : 0 < mu := by unfold mu; norm_num
      exact mul_nonneg this.le (Finset.sum_nonneg fun j _ => mul_nonneg (hc j).le (by positivity))
    have hvel := velocity_ineq hS hc hcs (hvb0 (n + 1)) (hvb0 (n + 2))
      (hvbL (n + 1) (by omega)) (hvbL (n + 2) (by omega))
    -- Potential step.
    obtain ⟨d, hd⟩ := hR1 n
    have hpot := Pot_step hK hr hrs hcross hc hzc (y n) (y (n + 1))
    simp_rw [hd] at hpot
    have hc1 : ∑ j, c j * (bv j + d) = d := by
      rw [show ∑ j, c j * (bv j + d) = ∑ j, c j * bv j + d * ∑ j, c j by
        rw [Finset.mul_sum, ← Finset.sum_add_distrib]; apply Finset.sum_congr rfl; intro j _; ring,
        hvb0 (n + 2), hcs]; ring
    have hw : ∑ j, pmarg K r (y (n + 1)) j * Real.exp (-(beta * (bv j + d))) =
        Real.exp (-(beta * d)) * Bs / A := by
      have hR2' : ∀ j, pmarg K r (y (n + 1)) j = c j * Real.exp (av j - bv j) / A := hR2 n
      simp_rw [hR2']
      rw [Finset.mul_sum, Finset.sum_div]
      apply Finset.sum_congr rfl; intro j _
      rw [show av j - (1 + beta) * bv j = (av j - bv j) + -(beta * bv j) by ring, Real.exp_add,
        show -(beta * (bv j + d)) = -(beta * bv j) + -(beta * d) by ring, Real.exp_add]
      field_simp
    rw [hc1, hw, Real.log_div (by positivity) hA.ne', Real.log_mul (Real.exp_pos _).ne' hBs.ne',
      Real.log_exp] at hpot
    have hb := beta_pos
    have hpot' : Pot K r c zc (y (n + 1)) - Pot K r c zc (y n) ≤ (1 / beta) * (Real.log A - Real.log Bs) := by
      have : -d - 1 / beta * (-(beta * d) + Real.log Bs - Real.log A) =
          (1 / beta) * (Real.log A - Real.log Bs) := by field_simp; ring
      linarith
    -- Energy step.
    have hE : E (n + 1) - E n ≤ (1 / beta) * (Real.log A - Real.log Bs + T) := by
      simp only [E]
      have hT : (1 / beta) * T = ∑ j, c j * Kf (bv j) - ∑ j, c j * Kf (av j) := by
        simp only [T]; field_simp
        rw [← Finset.sum_sub_distrib]; apply Finset.sum_congr rfl; intro j _; ring
      have : (1 / beta) * (Real.log A - Real.log Bs + T) =
          (1 / beta) * (Real.log A - Real.log Bs) + (1 / beta) * T := by ring
      rw [this, hT]
      have e1 : y (n + 1 + 1) = y (n + 2) := rfl
      simp only [show n + 1 + 1 = n + 2 by ring]
      linarith
    have hB2 : Real.exp T * A + δ ≤ Bs := by linarith
    have hpos : 0 < Real.exp T * A := mul_pos (Real.exp_pos _) hA
    have hlogB : Real.log (Real.exp T * A + δ) ≤ Real.log Bs := Real.log_le_log (by linarith) hB2
    have heq : Real.log (1 + δ / (Real.exp T * A)) =
        Real.log (Real.exp T * A + δ) - T - Real.log A := by
      rw [show 1 + δ / (Real.exp T * A) = (Real.exp T * A + δ) / (Real.exp T * A) by field_simp,
        Real.log_div (by linarith) hpos.ne', Real.log_mul (Real.exp_pos _).ne' hA.ne', Real.log_exp]
      ring
    rw [heq]
    have : beta * (E n - E (n + 1)) ≥ Real.log Bs - Real.log A - T := by
      have := mul_le_mul_of_nonneg_left hE hb.le
      have e : beta * ((1 / beta) * (Real.log A - Real.log Bs + T)) = Real.log A - Real.log Bs + T := by
        field_simp
      nlinarith
    linarith
  -- The energy is nonnegative on the tail.
  have hEnn : ∀ n ≥ N, 0 ≤ E n := by
    intro n hn
    have h1 := Pot_nonneg hK hr hzc (y n)
    have h2 : 0 ≤ ∑ j, c j * Kf (vb (n + 1) j) :=
      Finset.sum_nonneg fun j _ => mul_nonneg (hc j).le (Kf_nonneg (hvbabs (n + 1) (by omega) j))
    simp only [E]; linarith
  -- The tail energy converges, so its increments vanish.
  let E' : ℕ → ℝ := fun k => E (k + N)
  have hlogpos : ∀ n ≥ N, 0 ≤ beta * (E n - E (n + 1)) := by
    intro n hn
    refine le_trans (Real.log_nonneg ?_) (hstep n hn)
    have : 0 ≤ mu * (∑ j, c j * (vb (n + 1) j ^ 2 + vb (n + 2) j ^ 2)) /
        (Real.exp (beta * ∑ j, c j * (Kf (vb (n + 2) j) - Kf (vb (n + 1) j))) *
          ∑ j, c j * Real.exp (vb (n + 1) j - vb (n + 2) j)) := by
      apply div_nonneg
      · exact mul_nonneg (by unfold mu; norm_num)
          (Finset.sum_nonneg fun j _ => mul_nonneg (hc j).le (by positivity))
      · exact (mul_pos (Real.exp_pos _) (Finset.sum_pos (fun k _ => mul_pos (hc k) (Real.exp_pos _))
          Finset.univ_nonempty)).le
    linarith
  have hanti : Antitone E' := by
    apply antitone_nat_of_succ_le; intro k
    have := hlogpos (k + N) (by omega)
    have hb := beta_pos
    simp only [E', show k + 1 + N = k + N + 1 by ring]
    nlinarith
  have hbdd : BddBelow (Set.range E') := ⟨0, by rintro _ ⟨k, rfl⟩; exact hEnn (k + N) (by omega)⟩
  have hE'lim := tendsto_atTop_ciInf hanti hbdd
  have hdiff : Tendsto (fun k => beta * (E' k - E' (k + 1))) atTop (𝓝 0) := by
    have := (hE'lim.sub (hE'lim.comp (tendsto_add_atTop_nat 1))).const_mul beta
    simpa using this
  -- Bound the denominator.
  set Cb := Real.exp (beta * (Qc * Lc ^ 2 + Hc * Lc ^ 3)) * Real.exp (2 * Lc)
  have hden : ∀ n ≥ N,
      Real.exp (beta * ∑ j, c j * (Kf (vb (n + 2) j) - Kf (vb (n + 1) j))) *
        ∑ j, c j * Real.exp (vb (n + 1) j - vb (n + 2) j) ≤ Cb := by
    intro n hn
    have hb := beta_pos
    apply mul_le_mul _ _ (Finset.sum_nonneg fun j _ => (mul_pos (hc j) (Real.exp_pos _)).le)
      (Real.exp_pos _).le
    · apply Real.exp_le_exp.2
      apply mul_le_mul_of_nonneg_left _ hb.le
      calc ∑ j, c j * (Kf (vb (n + 2) j) - Kf (vb (n + 1) j)) ≤ ∑ j, c j * (Qc * Lc ^ 2 + Hc * Lc ^ 3) :=
            Finset.sum_le_sum fun j _ => mul_le_mul_of_nonneg_left (by
              linarith [Kf_le_max (hvbabs (n + 2) (by omega) j), Kf_nonneg (hvbabs (n + 1) (by omega) j)])
              (hc j).le
        _ = Qc * Lc ^ 2 + Hc * Lc ^ 3 := by rw [← Finset.sum_mul, hcs, one_mul]
    · calc ∑ j, c j * Real.exp (vb (n + 1) j - vb (n + 2) j) ≤ ∑ j, c j * Real.exp (2 * Lc) :=
            Finset.sum_le_sum fun j _ => mul_le_mul_of_nonneg_left (Real.exp_le_exp.2 (by
              have h1 := abs_le.1 (hvbabs (n + 1) (by omega) j)
              have h2 := abs_le.1 (hvbabs (n + 2) (by omega) j)
              linarith)) (hc j).le
        _ = Real.exp (2 * Lc) := by rw [← Finset.sum_mul, hcs, one_mul]
  -- The kinetic quantity tends to zero.
  have hδlim : Tendsto (fun k => mu * ∑ j, c j * (vb (k + N + 1) j ^ 2 + vb (k + N + 2) j ^ 2))
      atTop (𝓝 0) := by
    have hup : ∀ k, mu * ∑ j, c j * (vb (k + N + 1) j ^ 2 + vb (k + N + 2) j ^ 2) ≤
        Cb * (Real.exp (beta * (E' k - E' (k + 1))) - 1) := by
      intro k
      have hs := hstep (k + N) (by omega)
      set D := Real.exp (beta * ∑ j, c j * (Kf (vb (k + N + 2) j) - Kf (vb (k + N + 1) j))) *
        ∑ j, c j * Real.exp (vb (k + N + 1) j - vb (k + N + 2) j)
      have hD : 0 < D := mul_pos (Real.exp_pos _) (Finset.sum_pos (fun j _ =>
        mul_pos (hc j) (Real.exp_pos _)) Finset.univ_nonempty)
      have hDle := hden (k + N) (by omega)
      set δ := mu * ∑ j, c j * (vb (k + N + 1) j ^ 2 + vb (k + N + 2) j ^ 2)
      have hδ0 : 0 ≤ δ := mul_nonneg (by unfold mu; norm_num)
        (Finset.sum_nonneg fun j _ => mul_nonneg (hc j).le (by positivity))
      have h1 : 1 + δ / D ≤ Real.exp (beta * (E' k - E' (k + 1))) := by
        have := Real.exp_le_exp.2 hs
        rw [Real.exp_log (by positivity)] at this
        simpa [E', show k + N + 1 = k + 1 + N by ring] using this
      have h2 : δ ≤ D * (Real.exp (beta * (E' k - E' (k + 1))) - 1) := by
        have h := (div_le_iff₀ hD).1 (show δ / D ≤ Real.exp (beta * (E' k - E' (k + 1))) - 1 by linarith)
        linarith
      have h3 : 0 ≤ Real.exp (beta * (E' k - E' (k + 1))) - 1 := by
        have := Real.add_one_le_exp (beta * (E' k - E' (k + 1)))
        have := hlogpos (k + N) (by omega)
        simp only [E', show k + 1 + N = k + N + 1 by ring] at *
        linarith
      exact h2.trans (mul_le_mul_of_nonneg_right hDle h3)
    have hlim : Tendsto (fun k => Cb * (Real.exp (beta * (E' k - E' (k + 1))) - 1)) atTop (𝓝 0) := by
      have := ((Real.continuous_exp.tendsto 0).comp hdiff).sub_const 1
      simpa using this.const_mul Cb
    apply tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds hlim
    · intro k
      exact mul_nonneg (by unfold mu; norm_num)
        (Finset.sum_nonneg fun j _ => mul_nonneg (hc j).le (by positivity))
    · exact hup
  -- Each centered velocity tends to zero.
  have hvblim : ∀ j, Tendsto (fun n => vb n j) atTop (𝓝 0) := by
    intro j
    have hsq : Tendsto (fun k => vb (k + N + 1) j ^ 2) atTop (𝓝 0) := by
      have hbound : ∀ k, vb (k + N + 1) j ^ 2 ≤
          (1 / (mu * c j)) * (mu * ∑ i, c i * (vb (k + N + 1) i ^ 2 + vb (k + N + 2) i ^ 2)) := by
        intro k
        have hmu : 0 < mu := by unfold mu; norm_num
        have hcj := hc j
        rw [show (1 / (mu * c j)) * (mu * ∑ i, c i * (vb (k + N + 1) i ^ 2 + vb (k + N + 2) i ^ 2)) =
          (∑ i, c i * (vb (k + N + 1) i ^ 2 + vb (k + N + 2) i ^ 2)) / c j by field_simp]
        rw [le_div_iff₀ hcj]
        have := Finset.single_le_sum (f := fun i => c i * (vb (k + N + 1) i ^ 2 + vb (k + N + 2) i ^ 2))
          (fun i _ => mul_nonneg (hc i).le (by positivity)) (Finset.mem_univ j)
        nlinarith [sq_nonneg (vb (k + N + 2) j)]
      apply tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds
        (by simpa using hδlim.const_mul (1 / (mu * c j))) (fun k => sq_nonneg _) hbound
    have habs : Tendsto (fun k => |vb (k + N + 1) j|) atTop (𝓝 0) := by
      have := hsq.sqrt
      simpa [Real.sqrt_sq_eq_abs] using this
    have h1 : Tendsto (fun k => vb (k + N + 1) j) atTop (𝓝 0) :=
      (tendsto_zero_iff_abs_tendsto_zero _).2 habs
    have := (tendsto_add_atTop_iff_nat (f := fun n => vb n j) (N + 1)).1
      (by simpa [show ∀ k, k + (N + 1) = k + N + 1 by intro k; ring] using h1)
    exact this
  -- The intermediate marginals tend to c.
  have hplim : Tendsto (fun n => pmarg K r (y (n + 1))) atTop (𝓝 c) := by
    apply tendsto_pi_nhds.2; intro j
    have hexp : ∀ k, Tendsto (fun n => Real.exp (vb (n + 1) k - vb (n + 2) k)) atTop (𝓝 1) := by
      intro k
      have h1 := (hvblim k).comp (tendsto_add_atTop_nat 1)
      have h2 := (hvblim k).comp (tendsto_add_atTop_nat 2)
      have h3 : Tendsto (fun n => vb (n + 1) k - vb (n + 2) k) atTop (𝓝 0) := by
        simpa using h1.sub h2
      have h4 := (Real.continuous_exp.tendsto 0).comp h3
      rw [Real.exp_zero] at h4
      exact h4
    have hA : Tendsto (fun n => ∑ k, c k * Real.exp (vb (n + 1) k - vb (n + 2) k)) atTop (𝓝 1) := by
      have := tendsto_finset_sum (s := Finset.univ) fun k _ => (hexp k).const_mul (c k)
      simpa [hcs] using this
    simp_rw [hR2]
    have h := ((hexp j).const_mul (c j)).div hA one_ne_zero
    rw [mul_one, div_one] at h
    exact h
  -- The inputs converge, through the differentiable inverse of the gradient.
  have hy0 : ∀ n, y n j0 = 0 := by intro n; simp [y, hx0]
  have hcv : Valid c := ⟨hc, hcs⟩
  set astar := gInv hK hr hrs j0 (res j0 c)
  have hPhistar : Phi K r j0 astar = res j0 c := by
    simp only [astar, gInv]
    rw [qOf_res j0 hcs]
    obtain ⟨h0, hp⟩ := Zq_spec hK hr hrs j0 hcv
    unfold Phi; rw [emb_res j0 h0, hp]
  have hgcont : ContinuousAt (gInv hK hr hrs j0) (res j0 c) := by
    rw [← hPhistar]
    exact (gInv_hasStrictFDerivAt hK hr hrs hcross j0 astar).hasFDerivAt.continuousAt
  have hres : ∀ n, res j0 (y n) = gInv hK hr hrs j0 (res j0 (pmarg K r (y n))) := by
    intro n
    have := gInv_Phi hK hr hrs hcross j0 (res j0 (y n))
    unfold Phi at this; rw [emb_res j0 (hy0 n)] at this
    exact this.symm
  have hylim : Tendsto (fun n => y (n + 1)) atTop (𝓝 (emb j0 astar)) := by
    have h1 : Tendsto (fun n => res j0 (pmarg K r (y (n + 1)))) atTop (𝓝 (res j0 c)) :=
      ((resCL j0).continuous.tendsto c).comp hplim
    have h2 := hgcont.tendsto.comp h1
    have h3 := ((emb_continuous j0).tendsto _).comp h2
    refine h3.congr fun n => ?_
    simp only [Function.comp]
    rw [← hres (n + 1), emb_res j0 (hy0 (n + 1))]
  -- Conclude.
  let lim : J → ℝ := fun j => mlog K r c (emb j0 astar) j - mlog K r c (emb j0 astar) j0
  have hxlim : Tendsto (fun n => x (n + 3)) atTop (𝓝 lim) := by
    apply tendsto_pi_nhds.2; intro j
    have hm1 : ∀ n, x (n + 3) j = mlog K r c (y (n + 1)) j - mlog K r c (y (n + 1)) j0 := by
      intro n; rw [show n + 3 = n + 1 + 2 by ring]; exact hm (n + 1) j
    simp_rw [hm1]
    exact (((mlog_continuous hK hr hc j).tendsto _).comp hylim).sub
      (((mlog_continuous hK hr hc j0).tendsto _).comp hylim)
  exact ⟨lim, (tendsto_add_atTop_iff_nat 3).1 hxlim⟩

lemma logMap_scale {S : ℝ} (hS : 0 < S) (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i)
    (hc : ∀ j, 0 < c j) (y : J → ℝ) :
    logMap K (fun i => r i / S) (fun j => c j / S) y = logMap K r c y := by
  funext j
  unfold logMap colDen
  have hcd : 0 < ∑ i, K i j * (r i / rowDen K (fun h => Real.exp (y h)) i) :=
    colDen_pos hK hr (fun h => Real.exp_pos (y h)) j
  have e : ∑ i, K i j * (r i / S / rowDen K (fun h => Real.exp (y h)) i) =
      (∑ i, K i j * (r i / rowDen K (fun h => Real.exp (y h)) i)) / S := by
    rw [Finset.sum_div]; apply Finset.sum_congr rfl; intro i _; ring
  rw [e, Real.log_div (hc j).ne' hS.ne', Real.log_div hcd.ne' hS.ne']
  ring

/-- BDRS converges for every positive matrix with cross-ratios at most 43, given the certified
scalar inequality. -/
theorem cross_ratio_43_converges_of_scalar (hSc : ScalarIneq) {K : I → J → ℝ} {r : I → ℝ}
    {c v : J → ℝ} (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i) (hc : ∀ j, 0 < c j)
    (hmass : ∑ i, r i = ∑ j, c j) (hv : ∀ j, 0 < v j)
    (hcross : ∀ i l j h, K i j * K l h ≤ 43 * (K i h * K l j)) :
    ∃ a : I → ℝ, ∃ b : J → ℝ,
      (∀ i, 0 < a i) ∧ (∀ j, 0 < b j) ∧
      Tendsto (fun n => ((bdrsStep r c)^[n] (K, v)).1) atTop (𝓝 (fun i j => a i * K i j * b j)) ∧
      (∀ i, ∑ j, a i * K i j * b j = r i) ∧ (∀ j, ∑ i, a i * K i j * b j = c j) := by
  classical
  set j0 : J := Classical.arbitrary J
  obtain ⟨Q, hQ, hrecQ, hseed⟩ := original_has_recurrence hK hr hc hv
  set S := ∑ i, r i
  have hS : 0 < S := Finset.sum_pos (fun i _ => hr i) Finset.univ_nonempty
  have hr' : ∀ i, 0 < r i / S := fun i => div_pos (hr i) hS
  have hc' : ∀ j, 0 < c j / S := fun j => div_pos (hc j) hS
  have hrs' : ∑ i, r i / S = 1 := by rw [← Finset.sum_div, div_self hS.ne']
  have hcs' : ∑ j, c j / S = 1 := by rw [← Finset.sum_div, ← hmass, div_self hS.ne']
  have hlog := normalized_log_recurrence j0 hK hr hc hQ hrecQ
  have hx0 : ∀ n, logOrbit Q j0 n j0 = 0 := by
    intro n; simp [logOrbit, div_self (hQ n j0).ne']
  obtain ⟨s, ht⟩ := core_converges (r := fun i => r i / S) (c := fun j => c j / S) hSc hK hr' hrs' hc' hcs'
    hcross j0 (logOrbit Q j0) hx0 (by
      intro n
      rw [hlog n]
      funext j
      simp only [normalizedLogMap, logMap_scale hS hK hr hc])
  let u : J → ℝ := fun j => Real.exp (s j)
  have hu : ∀ j, 0 < u j := fun j => Real.exp_pos _
  have hl : Tendsto (fun n => ProjectiveReduction.normalize j0 (Q n)) atTop (𝓝 u) := by
    apply tendsto_pi_nhds.2
    intro j
    have hj := tendsto_pi_nhds.1 ht j
    have he := Real.continuous_exp.continuousAt.tendsto.comp hj
    change Tendsto (fun n => Q n j / Q n j0) atTop (𝓝 (Real.exp (s j)))
    simpa only [Function.comp_def, logOrbit, Real.exp_log (div_pos (hQ _ j) (hQ _ j0))] using he
  have hresult := R1_original j0 hK hr hc hmass hQ hu hl hrecQ
  let a : I → ℝ := fun i => r i / rowDen K u i
  have ha : ∀ i, 0 < a i := fun i => div_pos (hr i) (rowDen_pos hK hu i)
  have heq : scaledOutput K r c u = (fun i j => a i * K i j * u j) := by
    funext i j
    unfold scaledOutput
    rw [hresult.1 j]
    dsimp [a]
    ring
  refine ⟨a, u, ha, hu, ?_, ?_, ?_⟩
  · simpa only [hseed, heq] using hresult.2.1
  · simpa only [heq] using hresult.2.2.1
  · simpa only [heq] using hresult.2.2.2

end
end BDRS.CR43
