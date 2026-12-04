import Ma36Deriv
import GlobalConvergence
import CR43Main

/-!
# Ma's 36×6 six-cycle is a saddle

For Ma's data (the 36×6 matrix `M = K diag(8192, 32768, 2048, 1, 4, 256)`, row marginals
`w_ℓ/6`, uniform column marginals, and start `v = (1/4, 16, 2048, 1/4, 1/64, 1/32)`), the actual
BDRS run has mean-normalized log cumulative scalings `x n`. The state `(x 1, x 2)` is a fixed point
of the six-step map `Φ_M^[6]` of the normalized log BDRS state, whose derivative there has a real
eigenvalue above 2 and a positive real eigenvalue below `10⁻⁸`. Their eigenvectors have
mean-zero components, so both lie in the invariant space of normalized states.
-/

namespace BDRS.Ma36
open BDRS.CR43 BDRS.Cycle BDRS.ProjectiveReduction BDRS.PosteriorOverlap BDRS.MarginalOverlap
open Filter Set
open scoped BigOperators Topology
noncomputable section

/-! ## Eigenvalues of the rotated derivative -/

def Mreal (t : ℝ) : Matrix Col Col ℝ := fun i j =>
  2 * t * Gr i (j + 1) - Gr i j - if j = i - 2 then t ^ 2 else 0

lemma Mreal_rat (t : ℚ) : Mreal (t : ℝ) = (Rat.castHom ℝ).mapMatrix (Matrix.of (Mq t)) := by
  ext i j
  simp only [RingHom.mapMatrix_apply, Matrix.map_apply, Matrix.of_apply, Rat.coe_castHom, Mreal,
    Mq, Gr]
  split_ifs <;> push_cast <;> ring

lemma det_of_LU {L U Mm : Fin 6 → Fin 6 → ℚ} (h : LUOK L U Mm) :
    (Matrix.of Mm).det = dU U := by
  obtain ⟨hmul, hL0, hL1, hU0⟩ := h
  have hprod : Matrix.of Mm = Matrix.of L * Matrix.of U := by
    ext i j; rw [Matrix.mul_apply]; simp only [Matrix.of_apply]; rw [← hmul i j, s6_eq]
  have hLd : (Matrix.of L).det = 1 := by
    rw [Matrix.det_of_lowerTriangular]
    · simp [Fin.prod_univ_succ, hL1]
    · intro i j hij; exact hL0 i j hij
  have hUd : (Matrix.of U).det = dU U := by
    rw [Matrix.det_of_upperTriangular]
    · simp [Fin.prod_univ_succ, dU]; ring
    · intro i j hij; exact hU0 i j hij
  rw [hprod, Matrix.det_mul, hLd, hUd, one_mul]

lemma det_Mreal {t : ℚ} {L U : Fin 6 → Fin 6 → ℚ} (h : LUOK L U (Mq t)) :
    (Mreal (t : ℝ)).det = ((dU U : ℚ) : ℝ) := by
  rw [Mreal_rat, ← RingHom.map_det, det_of_LU h]; rfl

lemma Mreal_continuous : Continuous fun t => (Mreal t).det := by
  apply Continuous.matrix_det
  refine continuous_pi fun i => continuous_pi fun j => ?_
  simp only [Mreal]
  split_ifs <;> fun_prop

lemma shiftv_smul (t : ℝ) (v : Col → ℝ) : shiftv (t • v) = t • shiftv v := rfl

lemma DG_eigen {t : ℝ} {v : Col → ℝ} (hv : (Mreal t).mulVec v = 0) :
    DG (v, t • shiftv v) = t • (v, t • shiftv v) := by
  rw [DG_apply]
  apply Prod.ext
  · show unshiftv (t • shiftv v) = t • v
    funext j; simp [unshiftv, shiftv]
  · funext j
    show ∑ k, Gr (j + 1) k * (2 * (t * v (k - 1)) - v k) = t * (t * v (j - 1))
    have hrow := congrFun hv (j + 1)
    simp only [Matrix.mulVec, dotProduct, Mreal, Pi.zero_apply] at hrow
    have hs : ∑ k, Gr (j + 1) k * v (k - 1) = ∑ k, Gr (j + 1) (k + 1) * v k :=
      Fintype.sum_equiv (Equiv.subRight 1) _ _ (fun k => by simp)
    have hite : ∑ k, (if k = j + 1 - 2 then t ^ 2 else 0) * v k = t ^ 2 * v (j - 1) := by
      have hj : ∀ j : Col, j + 1 - 2 = j - 1 := by decide
      rw [hj j]
      simp [Finset.sum_ite_eq']
    have e1 : ∑ k, Gr (j + 1) k * (2 * (t * v (k - 1)) - v k) =
        2 * t * ∑ k, Gr (j + 1) k * v (k - 1) - ∑ k, Gr (j + 1) k * v k := by
      rw [Finset.mul_sum, ← Finset.sum_sub_distrib]
      apply Finset.sum_congr rfl; intro k _; ring
    have e2 : ∑ k, (2 * t * Gr (j + 1) (k + 1) - Gr (j + 1) k - (if k = j + 1 - 2 then t ^ 2 else 0)) * v k =
        2 * t * ∑ k, Gr (j + 1) (k + 1) * v k - ∑ k, Gr (j + 1) k * v k -
          ∑ k, (if k = j + 1 - 2 then t ^ 2 else 0) * v k := by
      rw [Finset.mul_sum, ← Finset.sum_sub_distrib, ← Finset.sum_sub_distrib]
      apply Finset.sum_congr rfl; intro k _; ring
    rw [e2, hite] at hrow
    rw [e1, hs]
    linarith

lemma DG_pow_eigen {w : (Col → ℝ) × (Col → ℝ)} {t : ℝ} (h : DG w = t • w) :
    ∀ n : ℕ, (DG ^ n) w = t ^ n • w := by
  intro n
  induction n with
  | zero => simp
  | succ n ih =>
    rw [pow_succ', ContinuousLinearMap.mul_apply, ih, map_smul, h, smul_smul, pow_succ']
    ring_nf

/-- An eigenvector of the rotated derivative in each interval where `det M_t` changes sign. -/
lemma eigen_of_root {t : ℝ} (ht : (Mreal t).det = 0) :
    ∃ w : (Col → ℝ) × (Col → ℝ), w ≠ 0 ∧ DG w = t • w := by
  obtain ⟨v, hv0, hv⟩ := Matrix.exists_mulVec_eq_zero_iff.2 ht
  refine ⟨(v, t • shiftv v), fun h => hv0 (congrArg Prod.fst h), DG_eigen hv⟩

lemma expanding_root : ∃ t : ℝ, (tuLo : ℝ) ≤ t ∧ t ≤ tuHi ∧ (Mreal t).det = 0 := by
  have hlo : (Mreal (tuLo : ℝ)).det < 0 := by
    rw [det_Mreal lu_uLo]; exact_mod_cast sign_uLo
  have hhi : 0 < (Mreal (tuHi : ℝ)).det := by
    rw [det_Mreal lu_uHi]; exact_mod_cast sign_uHi
  have hle : (tuLo : ℝ) ≤ tuHi := by norm_num [tuLo, tuHi]
  obtain ⟨t, ht, h0⟩ := intermediate_value_Icc hle Mreal_continuous.continuousOn ⟨hlo.le, hhi.le⟩
  exact ⟨t, ht.1, ht.2, h0⟩

lemma contracting_root : ∃ t : ℝ, (tsLo : ℝ) ≤ t ∧ t ≤ tsHi ∧ (Mreal t).det = 0 := by
  have hlo : 0 < (Mreal (tsLo : ℝ)).det := by
    rw [det_Mreal lu_sLo]; exact_mod_cast sign_sLo
  have hhi : (Mreal (tsHi : ℝ)).det < 0 := by
    rw [det_Mreal lu_sHi]; exact_mod_cast sign_sHi
  have hle : (tsLo : ℝ) ≤ tsHi := by norm_num [tsLo, tsHi]
  obtain ⟨t, ht, h0⟩ := intermediate_value_Icc' hle Mreal_continuous.continuousOn ⟨hhi.le, hlo.le⟩
  exact ⟨t, ht.1, ht.2, h0⟩

/-! ## Eigenvectors lie in the mean-zero state space -/

theorem Gt_colsum : ∀ h : Fin 6, s6 (fun i => Gt i h) = 0 := by decide +kernel

lemma Gr_colsum (h : Col) : ∑ i, Gr i h = 0 := by
  have := congrArg (fun x : ℚ => (x : ℝ)) (Gt_colsum h)
  simp only [s6_cast, Rat.cast_zero] at this
  exact this

lemma sum_unshift (x : Col → ℝ) : ∑ j, unshiftv x j = ∑ j, x j :=
  Fintype.sum_equiv (Equiv.addRight 1) _ _ (fun _ => rfl)

lemma DG_snd_sum (h : (Col → ℝ) × (Col → ℝ)) : ∑ j, (DG h).2 j = 0 := by
  rw [DG_apply]
  simp only
  rw [sum_unshift, Finset.sum_comm]
  simp_rw [← Finset.sum_mul, Gr_colsum, zero_mul, Finset.sum_const_zero]

lemma DG_fst_sum (h : (Col → ℝ) × (Col → ℝ)) : ∑ j, (DG h).1 j = ∑ j, h.2 j := by
  rw [DG_apply]; exact sum_unshift _

lemma DG6_sum (w : (Col → ℝ) × (Col → ℝ)) :
    ∑ j, ((DG ^ 6) w).1 j = 0 ∧ ∑ j, ((DG ^ 6) w).2 j = 0 := by
  have e : (DG ^ 6) w = DG (DG ((DG ^ 4) w)) := by
    rw [show (6 : ℕ) = 4 + 1 + 1 from rfl, pow_succ', pow_succ']; rfl
  rw [e, DG_fst_sum]
  exact ⟨DG_snd_sum _, DG_snd_sum _⟩

/-- An eigenvector of `DG^6` with a nonzero eigenvalue has both components of mean zero, so it
lies in the invariant subspace of mean-normalized states and is not a gauge direction. -/
lemma eigen_mean_zero {w : (Col → ℝ) × (Col → ℝ)} {l : ℝ} (hl : l ≠ 0)
    (h : (DG ^ 6) w = l • w) : ∑ j, w.1 j = 0 ∧ ∑ j, w.2 j = 0 := by
  obtain ⟨h1, h2⟩ := DG6_sum w
  rw [h] at h1 h2
  simp only [Prod.smul_fst, Prod.smul_snd, Pi.smul_apply, smul_eq_mul, ← Finset.mul_sum] at h1 h2
  exact ⟨(mul_eq_zero.1 h1).resolve_left hl, (mul_eq_zero.1 h2).resolve_left hl⟩

/-! ## Ma's original input -/

def Dm (j : Col) : ℝ := u1r j
def Mm : Row → Col → ℝ := fun p j => K p j * Dm j
def vr (j : Col) : ℝ := (vq j : ℝ)

lemma hM : ∀ p j, 0 < Mm p j := fun p j => mul_pos (hK p j) (u1_pos j)

lemma piv_M (y : Col → ℝ) (p : Row) (j : Col) :
    piv Mm y p j = piv K (fun h => y h + Real.log (Dm h)) p j := by
  have e : ∀ h, Mm p h * Real.exp (y h) = K p h * Real.exp (y h + Real.log (Dm h)) := by
    intro h; rw [Real.exp_add, Real.exp_log (show 0 < Dm h from u1_pos h)]; unfold Mm; ring
  unfold piv rowSum; simp_rw [e]

lemma mlog_M (y : Col → ℝ) (j : Col) :
    mlog Mm r c y j = mlog K r c (fun h => y h + Real.log (Dm h)) j - Real.log (Dm j) := by
  unfold mlog pmarg; simp_rw [piv_M]; ring

/-- The normalized log BDRS state map for Ma's original matrix. -/
def NmM (y : Col → ℝ) : Col → ℝ := fun j => mlog Mm r c y j - (∑ k, mlog Mm r c y k) / 6
def PhiM (s : (Col → ℝ) × (Col → ℝ)) : (Col → ℝ) × (Col → ℝ) :=
  (s.2, NmM fun j => 2 * s.2 j - s.1 j)

def Tr (s : (Col → ℝ) × (Col → ℝ)) : (Col → ℝ) × (Col → ℝ) :=
  (fun j => s.1 j + astar j, fun j => s.2 j + astar j)
def Trinv (s : (Col → ℝ) × (Col → ℝ)) : (Col → ℝ) × (Col → ℝ) :=
  (fun j => s.1 j - astar j, fun j => s.2 j - astar j)

lemma logD_eq : (fun h => Real.log (Dm h)) = fun h => astar h + meanv (fun k => Real.log (u1r k)) := by
  funext h; unfold astar Dm; ring

lemma NmM_eq (y : Col → ℝ) : NmM y = fun j => Nm (fun h => y h + astar h) j - astar j := by
  have hshift : ∀ k, mlog K r c (fun h => y h + Real.log (Dm h)) k =
      mlog K r c (fun h => y h + astar h) k + meanv (fun k => Real.log (u1r k)) := by
    intro k
    have : (fun h => y h + Real.log (Dm h)) =
        fun h => (y h + astar h) + meanv (fun k => Real.log (u1r k)) := by
      funext h; unfold astar Dm; ring
    rw [this, mlog_const]
  have hk : ∀ k, mlog Mm r c y k = mlog K r c (fun h => y h + astar h) k - astar k := by
    intro k; rw [mlog_M, hshift k]; unfold astar Dm; ring
  have hmean : ∑ k, astar k = 0 := by
    simp only [astar, meanv, Finset.sum_sub_distrib, Finset.sum_const, Finset.card_univ,
      Fintype.card_fin, nsmul_eq_mul]; ring
  funext j
  simp only [NmM, Nm, hk, Finset.sum_sub_distrib, hmean]
  ring

lemma PhiM_conj : PhiM = Trinv ∘ Phi ∘ Tr := by
  funext s
  simp only [Function.comp, PhiM, Phi, Tr, Trinv]
  congr 1
  · funext j; ring
  · rw [NmM_eq]; congr 1; funext j; congr 1
    · congr 1; funext h; ring

lemma Tr_Trinv (s : (Col → ℝ) × (Col → ℝ)) : Tr (Trinv s) = s := by
  simp only [Tr, Trinv, sub_add_cancel]

lemma PhiM_iterate (n : ℕ) : PhiM^[n] = Trinv ∘ Phi^[n] ∘ Tr := by
  induction n with
  | zero => funext s; simp [Tr, Trinv]
  | succ n ih =>
    rw [Function.iterate_succ', ih, PhiM_conj]
    funext s; simp only [Function.comp_apply, Tr_Trinv]
    rw [Function.iterate_succ_apply']

/-! ## The actual BDRS run -/

def Qrun : ℕ → Col → ℝ := recurrence Mm r c (fun j => 1 / vr j) (fun _ => 1)
def xrun (n : ℕ) : Col → ℝ := fun j => Real.log (Qrun n j) - meanv (fun k => Real.log (Qrun n k))

lemma vr_pos (j : Col) : 0 < vr j := by
  have : 0 < vq j := by revert j; decide +kernel
  unfold vr; exact_mod_cast this

lemma Qrun_pos : ∀ n j, 0 < Qrun n j :=
  recurrence_positive hM hr hc (fun j => div_pos one_pos (vr_pos j)) (fun _ => one_pos)

lemma seed_run : seed Mm Qrun = (Mm, vr) := by
  apply Prod.ext
  · funext p j; simp [seed, Qrun]
  · funext j; simp [seed, Qrun, (vr_pos j).ne']

lemma NmM_const (y : Col → ℝ) (t : ℝ) : NmM (fun k => y k + t) = NmM y := by
  rw [NmM_eq, NmM_eq]
  funext j
  rw [show (fun h => y h + t + astar h) = fun h => (y h + astar h) + t from funext fun h => by ring,
    Nm_const]

lemma log_run (n : ℕ) (j : Col) :
    Real.log (Qrun (n + 2) j) =
      mlog Mm r c (fun h => 2 * Real.log (Qrun (n + 1) h) - Real.log (Qrun n h)) j := by
  have hrec := recurrence_relation Mm r c (fun j => 1 / vr j) (fun _ => 1) n j
  have hQ := Qrun_pos
  rw [← logMap_eq_mlog hM hr hc, logMap_eq_log_sinkhorn hM hr hc]
  have e : (fun h => Real.exp (2 * Real.log (Qrun (n + 1) h) - Real.log (Qrun n h))) =
      extrap Qrun n := by
    funext h
    rw [Real.exp_sub, Real.exp_log (hQ n h), extrap,
      show 2 * Real.log (Qrun (n + 1) h) = Real.log (Qrun (n + 1) h ^ 2) by rw [Real.log_pow]; push_cast; ring,
      Real.exp_log (pow_pos (hQ (n + 1) h) 2)]
  rw [e]
  unfold Qrun at hrec ⊢
  rw [hrec]

lemma xrun_step (n : ℕ) : PhiM (xrun n, xrun (n + 1)) = (xrun (n + 1), xrun (n + 2)) := by
  simp only [PhiM]
  congr 1
  have hy : (fun h => 2 * xrun (n + 1) h - xrun n h) = fun h => (2 * Real.log (Qrun (n + 1) h) -
      Real.log (Qrun n h)) + (meanv (fun k => Real.log (Qrun n k)) -
        2 * meanv (fun k => Real.log (Qrun (n + 1) k))) := by
    funext h; simp only [xrun]; ring
  rw [hy, NmM_const]
  funext j
  have hsum : ∑ k, Real.log (Qrun (n + 2) k) =
      ∑ k, mlog Mm r c (fun h => 2 * Real.log (Qrun (n + 1) h) - Real.log (Qrun n h)) k :=
    Finset.sum_congr rfl fun k _ => log_run n k
  simp only [NmM, xrun, meanv]
  rw [log_run n j, hsum]

lemma xrun_one : xrun 1 = fun _ => 0 := by
  funext j; simp [xrun, Qrun, meanv]

lemma Qrun_two (j : Col) : Qrun 2 j = (beta0Q : ℝ) * (Q2q j : ℝ) := by
  have hrec := recurrence_relation Mm r c (fun j => 1 / vr j) (fun _ => 1) 0 j
  unfold Qrun; rw [← hrec]
  have hext : extrap (recurrence Mm r c (fun j => 1 / vr j) (fun _ => 1)) 0 = vr := by
    funext h; simp [extrap, (vr_pos h).ne']
  rw [hext]
  have hf := congrArg (fun x : ℚ => (x : ℝ)) (first_step j)
  push_cast at hf
  unfold sinkhorn c
  rw [← hf]
  congr 1
  unfold colDen colDenQ rowDen
  rw [rs_cast]
  apply Finset.sum_congr rfl; intro p _
  rw [Rat.cast_mul, Rat.cast_div, s6_cast]
  simp only [Mm, K, Dm, u1r, r, vr, Mq0, Rat.cast_mul]

lemma xrun_two : xrun 2 = fun j => bstar j - astar j := by
  have hb := beta0_pos
  have hQ2 : ∀ j, (0 : ℝ) < Q2q j := fun j => by
    have : 0 < Q2q j := by revert j; decide +kernel
    exact_mod_cast this
  have hlog : ∀ j, Real.log (Qrun 2 j) = Real.log (beta0Q : ℝ) + Real.log (u2r j) - Real.log (u1r j) := by
    intro j
    rw [Qrun_two, Real.log_mul (by exact_mod_cast hb.ne') (hQ2 j).ne']
    have e := congrArg (fun x : ℚ => (x : ℝ)) (u2_Q2 j)
    push_cast at e
    unfold u2r u1r
    rw [e, Real.log_mul (hQ2 j).ne' (by have := u1_pos j; unfold u1r at this; exact this.ne')]
    ring
  funext j
  simp only [xrun, hlog, bstar, astar, meanv, Finset.sum_sub_distrib, Finset.sum_add_distrib,
    Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]
  ring

/-- The BDRS state `(x 1, x 2)` corresponds to the cycle point under the translation. -/
lemma xstar_eq : (xrun 1, xrun 2) = Trinv sstar := by
  rw [xrun_one, xrun_two]
  simp only [Trinv, sstar, sub_self]

/-! ## The saddle theorem -/

lemma Tr_hasFDerivAt (s : (Col → ℝ) × (Col → ℝ)) :
    HasFDerivAt Tr (ContinuousLinearMap.id ℝ _) s :=
  (hasFDerivAt_id s).add_const (astar, astar) |>.congr_of_eventuallyEq
    (Filter.Eventually.of_forall fun s => by simp [Tr]; rfl)

lemma Trinv_hasFDerivAt (s : (Col → ℝ) × (Col → ℝ)) :
    HasFDerivAt Trinv (ContinuousLinearMap.id ℝ _) s :=
  (hasFDerivAt_id s).sub_const (astar, astar) |>.congr_of_eventuallyEq
    (Filter.Eventually.of_forall fun s => by simp [Trinv]; rfl)

/-- **Ma's 36×6 six-cycle is a saddle.** For Ma's original data, the mean-normalized log
cumulative scalings `xrun n` of the actual BDRS run (started at `(M, v)`) satisfy the state
recurrence `Φ_M`, the state `(x 1, x 2)` is a fixed point of the six-step map `Φ_M^[6]`, and the
derivative of `Φ_M^[6]` at that point has an eigenvector with real eigenvalue greater than 2 and
an eigenvector with positive real eigenvalue less than `10⁻⁸`. -/
theorem ma36_cycle_is_saddle :
    seed Mm Qrun = (Mm, vr) ∧
    (∀ n, PhiM (xrun n, xrun (n + 1)) = (xrun (n + 1), xrun (n + 2))) ∧
    PhiM^[6] (xrun 1, xrun 2) = (xrun 1, xrun 2) ∧
    ∃ D : ((Col → ℝ) × (Col → ℝ)) →L[ℝ] ((Col → ℝ) × (Col → ℝ)),
      HasFDerivAt (PhiM^[6]) D (xrun 1, xrun 2) ∧
      (∃ w, w ≠ 0 ∧ (∑ j, w.1 j = 0 ∧ ∑ j, w.2 j = 0) ∧
        ∃ lu : ℝ, 2 < lu ∧ D w = lu • w) ∧
      (∃ w, w ≠ 0 ∧ (∑ j, w.1 j = 0 ∧ ∑ j, w.2 j = 0) ∧
        ∃ ls : ℝ, 0 < ls ∧ ls < 1 / 10 ^ 8 ∧ D w = ls • w) := by
  have hfix6 : Phi^[6] sstar = sstar := by
    rw [Phi_six]; exact Function.iterate_fixed Gmap_fixed 6
  refine ⟨seed_run, xrun_step, ?_, DG ^ 6, ?_, ?_, ?_⟩
  · rw [xstar_eq, PhiM_iterate]
    simp only [Function.comp_apply, Tr_Trinv, hfix6]
  · rw [xstar_eq, PhiM_iterate]
    have hG : HasFDerivAt (Phi^[6]) (DG ^ 6) (Tr (Trinv sstar)) := by
      rw [Tr_Trinv, Phi_six]; exact Gmap_hasFDerivAt.iterate Gmap_fixed 6
    have h2 := hG.comp (Trinv sstar) (Tr_hasFDerivAt _)
    have h3 := (Trinv_hasFDerivAt _).comp (Trinv sstar) h2
    simpa using h3
  · obtain ⟨t, ht1, ht2, hdet⟩ := expanding_root
    obtain ⟨w, hw, hDw⟩ := eigen_of_root hdet
    have ht0 : 0 < t := lt_of_lt_of_le (by norm_num [tuLo]) ht1
    refine ⟨w, hw, eigen_mean_zero (pow_pos ht0 6).ne' (DG_pow_eigen hDw 6), t ^ 6, ?_,
      DG_pow_eigen hDw 6⟩
    have : (tuLo : ℝ) ^ 6 ≤ t ^ 6 :=
      pow_le_pow_left₀ (by norm_num [tuLo]) ht1 6
    have h2 : (2 : ℝ) < (tuLo : ℝ) ^ 6 := by norm_num [tuLo]
    linarith
  · obtain ⟨t, ht1, ht2, hdet⟩ := contracting_root
    obtain ⟨w, hw, hDw⟩ := eigen_of_root hdet
    have ht0 : 0 < t := lt_of_lt_of_le (by norm_num [tsLo]) ht1
    refine ⟨w, hw, eigen_mean_zero (pow_pos ht0 6).ne' (DG_pow_eigen hDw 6), t ^ 6, pow_pos ht0 6,
      ?_, DG_pow_eigen hDw 6⟩
    have : t ^ 6 ≤ (tsHi : ℝ) ^ 6 := pow_le_pow_left₀ ht0.le ht2 6
    have h2 : (tsHi : ℝ) ^ 6 < 1 / 10 ^ 8 := by norm_num [tsHi]
    linarith

#print axioms ma36_cycle_is_saddle

end
end BDRS.Ma36
