import ReducedFourThreeTaylor
import ReducedFourThreeStability

namespace BDRS.ReducedFourThree
open BDRS.Cycle BDRS.ProjectiveCycle BDRS.ProjectiveReduction BDRS.RationalRoot BDRS.Shooting Taylor
open scoped BigOperators
noncomputable section

def rootRow (u : Controls → ℝ) (t : Times) (i : Rows) (j : Cols) : ℝ :=
  P t i j*raw (cur t j) (prev t j) u/rowD (P t i) (cur t) (prev t) u
def rootCol (u : Controls → ℝ) (t : Times) (j : Cols) (i : Rows) : ℝ :=
  (W t j i/rowD (P t i) (cur t) (prev t) u)/mix (P t) (W t j) (cur t) (prev t) u

def rootTol : ℝ := 1/10^65
def posteriorError : ℤ := 64

private lemma narrow {u : Controls → ℝ} (hu : ∀ h, |u h-1| ≤ rootTol) (h : Controls) :
    |u h-1| ≤ radius := (hu h).trans (by norm_num [rootTol, radius])

private lemma P_le_one (t : Times) (i : Rows) (j : Cols) : P t i j ≤ 1 := by
  rw [← P_sum t i]
  exact Finset.single_le_sum (fun k _ => (P_pos t i k).le) (Finset.mem_univ j)

private lemma W_le_one (t : Times) (j : Cols) (i : Rows) : W t j i ≤ 1 := by
  rw [← W_sum t j]
  exact Finset.single_le_sum (fun k _ => (W_pos t j k).le) (Finset.mem_univ i)

lemma rootRow_close {u : Controls → ℝ} (hu : ∀ h, |u h-1| ≤ rootTol)
    (t : Times) (i : Rows) (j : Cols) :
    |rootRow u t i j-Phat t i j| ≤ amount posteriorError := by
  have he := selected_raw_variation hu (by norm_num [rootTol]) (by norm_num [rootTol])
    (cur t j) (prev t j)
  have hd := rowD_variation (fun k => (P_pos t i k).le) (P_sum t i) hu
    (by norm_num [rootTol]) (by norm_num [rootTol]) (cur t) (prev t)
  have hh : |P t i j*raw (cur t j) (prev t j) u-P t i j| ≤ (12*rootTol)*P t i j := by
    rw [show P t i j*raw (cur t j) (prev t j) u-P t i j =
      P t i j*(raw (cur t j) (prev t j) u-1) by ring,
      abs_mul, abs_of_pos (P_pos t i j), mul_comm (12*rootTol)]
    exact mul_le_mul_of_nonneg_left he (P_pos t i j).le
  have hr := normalized_quotient_variation (P_pos t i j).le (P_le_one t i j)
    (r := 12*rootTol) (by norm_num [rootTol]) (by norm_num [rootTol]) hh hd
  exact (abs_sub_le _ (P t i j) _).trans
    ((add_le_add hr (P_rounding t i j)).trans (by norm_num [rootTol, amount, unit, posteriorError, eps]))

lemma rootCol_close {u : Controls → ℝ} (hu : ∀ h, |u h-1| ≤ rootTol)
    (t : Times) (j : Cols) (i : Rows) :
    |rootCol u t j i-What t j i| ≤ amount posteriorError := by
  have hd := rowD_variation (fun k => (P_pos t i k).le) (P_sum t i) hu
    (by norm_num [rootTol]) (by norm_num [rootTol]) (cur t) (prev t)
  have he := inverse_variation (by norm_num [rootTol]) (by norm_num [rootTol]) hd
  have hm := mix_variation (fun i k => (P_pos t i k).le) (P_sum t)
    (fun i => (W_pos t j i).le) (W_sum t j) hu
    (by norm_num [rootTol]) (by norm_num [rootTol]) (cur t) (prev t)
  have hh : |W t j i/rowD (P t i) (cur t) (prev t) u-W t j i| ≤ (24*rootTol)*W t j i := by
    rw [show W t j i/rowD (P t i) (cur t) (prev t) u-W t j i =
        W t j i*(1/rowD (P t i) (cur t) (prev t) u-1) by ring, abs_mul,
      abs_of_pos (W_pos t j i), mul_comm (24*rootTol)]
    exact mul_le_mul_of_nonneg_left (he.trans_eq (by ring)) (W_pos t j i).le
  have hr := normalized_quotient_variation (W_pos t j i).le (W_le_one t j i)
    (r := 24*rootTol) (by norm_num [rootTol]) (by norm_num [rootTol]) hh hm
  exact (abs_sub_le _ (W t j i) _).trans
    ((add_le_add hr (W_rounding t j i)).trans (by norm_num [rootTol, amount, unit, posteriorError, eps]))

lemma rootRow_sum {u : Controls → ℝ} (hu : ∀ h, |u h-1| ≤ rootTol)
    (t : Times) (i : Rows) : (∑ j, rootRow u t i j) = 1 := by
  simp only [rootRow, ← Finset.sum_div]
  exact div_self (rowD_control_pos (narrow hu) t i).ne'

lemma rootCol_sum {u : Controls → ℝ} (hu : ∀ h, |u h-1| ≤ rootTol)
    (t : Times) (j : Cols) : (∑ i, rootCol u t j i) = 1 := by
  simp only [rootCol, ← Finset.sum_div]
  exact div_self (mix_control_pos (narrow hu) t j).ne'

lemma rootRow_pos {u : Controls → ℝ} (hu : ∀ h, |u h-1| ≤ rootTol)
    (t : Times) (i : Rows) (j : Cols) : 0 < rootRow u t i j := by
  exact div_pos (mul_pos (P_pos t i j)
    (div_pos (sq_pos_of_pos (factor_pos (narrow hu) _)) (factor_pos (narrow hu) _)))
    (rowD_control_pos (narrow hu) t i)

lemma rootCol_pos {u : Controls → ℝ} (hu : ∀ h, |u h-1| ≤ rootTol)
    (t : Times) (j : Cols) (i : Rows) : 0 < rootCol u t j i := by
  exact div_pos (div_pos (W_pos t j i) (rowD_control_pos (narrow hu) t i))
    (mix_control_pos (narrow hu) t j)

def rootCur (v : Coordinates) (j : Cols) : ℝ :=
  if hj : j.val < 2 then v (first ⟨j.val,hj⟩) else 0
def rootPrev (v : Coordinates) (j : Cols) : ℝ :=
  if hj : j.val < 2 then v (second ⟨j.val,hj⟩) else 0

def rootRaw (v : Coordinates) (j : Cols) : ℝ := (1+rootCur v j)^2/(1+rootPrev v j)
def rootDen (p : Rows → Cols → ℝ) (v : Coordinates) (i : Rows) : ℝ :=
  ∑ j, p i j*rootRaw v j
def rootMix (p : Rows → Cols → ℝ) (w : Cols → Rows → ℝ) (v : Coordinates) (j : Cols) : ℝ :=
  ∑ i, w j i/rootDen p v i
def rootStep (p : Rows → Cols → ℝ) (w : Cols → Rows → ℝ) (v : Coordinates) (i : State) : ℝ :=
  if hi : i.val < 2 then rootMix p w v 2/rootMix p w v ⟨i.val,by omega⟩-1
  else v (shift i)

def rootState (u : Controls → ℝ) (t : Times) (v : Coordinates) :
    (Cols → ℝ) × (Cols → ℝ) :=
  (fun j => phaseVector u t j*(1+rootCur v j),
    fun j => phaseVector u (t-1) j*(1+rootPrev v j))

lemma rootState_scaled (u : Controls → ℝ) (t : Times) (v : Coordinates) :
    rootState u t v = scaledState t (fun i => phaseCoords u t i*(1+v i)) := by
  apply Prod.ext <;> funext j <;> by_cases hj : j.val < 2
  · have hi : (first ⟨j.val,hj⟩).val < 2 := hj
    simp only [rootState, scaledState, phaseVector, cur, localCur, factor, rootCur,
      dite_eq_left hj, phaseCoords, dite_eq_left hi]
    change center t j*u (slot t ⟨j.val,hj⟩)*(1+v (first ⟨j.val,hj⟩)) =
      center t j*(u (slot t ⟨j.val,hj⟩)*(1+v (first ⟨j.val,hj⟩)))
    ring
  · simp only [rootState, scaledState, phaseVector, cur, localCur, factor, rootCur,
      dite_eq_right hj, add_zero, mul_one]
  · have hi : ¬ (second ⟨j.val,hj⟩).val < 2 := by simp [second]
    have he : (⟨(second ⟨j.val,hj⟩).val-2, by simp [second]; omega⟩ : Fin 2) = ⟨j.val,hj⟩ := by
      ext
      simp [second]
    simp only [rootState, scaledState, phaseVector, cur, localPrev, factor, rootPrev,
      dite_eq_left hj, phaseCoords, dite_eq_right hi, he]
    ring
  · simp only [rootState, scaledState, phaseVector, cur, localPrev, factor, rootPrev,
      dite_eq_right hj, add_zero, mul_one]

private lemma rootRow_physical (u : Controls → ℝ)
    (t : Times) (i : Rows) (j : Cols) :
    rootRow u t i j = K i j*phaseInput u t j/rowDen K (phaseInput u t) i := by
  rw [rootRow, P_actual, rowDen_factor, input_factor]
  ring

private lemma rootCol_physical {u : Controls → ℝ} (hu : ∀ h, |u h-1| ≤ rootTol)
    (t : Times) (j : Cols) (i : Rows) :
    rootCol u t j i = r i*K i j/rowDen K (phaseInput u t) i/colDen K r (phaseInput u t) j := by
  rw [rootCol, rowDen_factor, colDen_factor (narrow hu), colDen_center, W, P_actual]
  field_simp [ne_of_gt (Hmass_pos t j), ne_of_gt (centerInput_pos t j)]

lemma rootState_step {u : Controls → ℝ} (hu : ∀ h, |u h-1| ≤ rootTol)
    (hF : ∀ o, model.F u o = 0) (t : Times) {v : Coordinates} (hv : ∀ i, -1 < v i) :
    positiveStateStep K r c 2 (rootState u t v) =
      rootState u (t+1) (rootStep (rootRow u t) (rootCol u t) v) := by
  have hcur (j) : 0 < 1+rootCur v j := by
    unfold rootCur
    split
    · linarith [hv (first ⟨j.val,‹j.val < 2›⟩)]
    · norm_num
  have hprev (j) : 0 < 1+rootPrev v j := by
    unfold rootPrev
    split
    · linarith [hv (second ⟨j.val,‹j.val < 2›⟩)]
    · norm_num
  let s := rootState u t v
  let z : Cols → ℝ := fun j => (s.1 j)^2/s.2 j
  have hz (j) : z j = phaseInput u t j*rootRaw v j := by
    simp only [z, s, rootState, phaseInput, rootRaw, mul_pow, div_mul_div_comm]
  have hzpos (j) : 0 < z j := by
    rw [hz]
    exact mul_pos (phaseInput_pos (narrow hu) t j)
      (div_pos (sq_pos_of_pos (hcur j)) (hprev j))
  have hd (i) : rowDen K z i =
      rowDen K (phaseInput u t) i*rootDen (rootRow u t) v i := by
    simp only [rowDen, rootDen, Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro j _
    rw [hz, rootRow_physical u]
    change _ = rowDen K (phaseInput u t) i*_
    field_simp [(rowDen_pos K_pos (phaseInput_pos (narrow hu) t) i).ne']
  have hm (j) : colDen K r z j =
      colDen K r (phaseInput u t) j*rootMix (rootRow u t) (rootCol u t) v j := by
    rw [colDen, rootMix, Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro i _
    rw [hd, rootCol_physical hu]
    have hc := (colDen_pos K_pos r_pos (phaseInput_pos (narrow hu) t) j).ne'
    have hd0 := (rowDen_pos K_pos (phaseInput_pos (narrow hu) t) i).ne'
    have hn : rootDen (rootRow u t) v i ≠ 0 := by
      intro h
      have he := hd i
      rw [h, mul_zero] at he
      exact (rowDen_pos K_pos hzpos i).ne' he
    field_simp [hc, hd0, hn]
  have hnew (j) : (positiveStateStep K r c 2 s).1 j =
      phaseVector u (t+1) j*(rootMix (rootRow u t) (rootCol u t) v 2/
        rootMix (rootRow u t) (rootCol u t) v j) := by
    change normalize 2 (sinkhorn K r c z) j = _
    rw [normalized_sinkhorn_coordinate hzpos, hm, hm,
      ← congrFun (shooting_root_phase_equations (narrow hu) hF t) j,
      normalized_sinkhorn_coordinate (phaseInput_pos (narrow hu) t)]
    rw [div_mul_div_comm]
    ring
  apply Prod.ext <;> funext j <;> by_cases hj : j.val < 2
  · rw [hnew]
    have hi : (first ⟨j.val,hj⟩).val < 2 := hj
    simp only [rootState, rootCur, rootStep, dite_eq_left hj, dite_eq_left hi]
    have he : (⟨(first ⟨j.val,hj⟩).val, by omega⟩ : Cols) = j := Fin.ext rfl
    rw [he]
    ring
  · have he : j = 2 := Fin.ext (by omega)
    subst j
    rw [hnew]
    have hne : rootMix (rootRow u t) (rootCol u t) v 2 ≠ 0 := by
      intro h
      have he := hm 2
      rw [h, mul_zero] at he
      exact (colDen_pos K_pos r_pos hzpos 2).ne' he
    simp [rootState, rootCur, hne]
  · have hi : ¬ (second ⟨j.val,hj⟩).val < 2 := by simp [second]
    have he : shift (second ⟨j.val,hj⟩) = first ⟨j.val,hj⟩ := by ext; simp [second, shift, first]
    simp only [positiveStateStep, rootState, rootCur, rootPrev, rootStep,
      add_sub_cancel_right, dite_eq_left hj, dite_eq_right hi, he]
  · simp only [positiveStateStep, rootState, rootCur, rootPrev,
      add_sub_cancel_right, dite_eq_right hj]

end
end BDRS.ReducedFourThree
