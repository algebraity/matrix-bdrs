import CR43Lower

/-!
# From the cell checks to the scalar inequality

The adaptive cover and the plan tree are sound, and the four charts of the root cell cover every
`(a, b, T)` in the domain of `ScalarIneq`, so the kernel-checked certificate proves `ScalarIneq`.
-/

namespace BDRS.CR43.Checker
open BDRS.CR43
noncomputable section

def chartA (fixedA : Bool) (sgn : ℤ) (C : ℝ) : ℝ := if fixedA then (sgn : ℝ) else C
def chartB (fixedA : Bool) (sgn : ℤ) (C : ℝ) : ℝ := if fixedA then C else (sgn : ℝ)

/-- A cell lying inside the root cell, with nonempty intervals. -/
def Sub (c : Cell) : Prop :=
  0 ≤ c.radius.lo ∧ c.radius.lo ≤ c.radius.hi ∧ c.radius.hi ≤ L.hi ∧
  -U ≤ c.coord.lo ∧ c.coord.lo ≤ c.coord.hi ∧ c.coord.hi ≤ U ∧
  0 ≤ c.frac.lo ∧ c.frac.lo ≤ c.frac.hi ∧ c.frac.hi ≤ U

def CellPt (c : Cell) (ρ C f : ℝ) : Prop := Mem c.radius ρ ∧ Mem c.coord C ∧ Mem c.frac f

/-- Soundness of a cell for a chart. -/
def Good (fixedA : Bool) (sgn : ℤ) (c : Cell) : Prop :=
  Sub c → ∀ ρ C f, CellPt c ρ C f →
    0 ≤ gT ρ (chartA fixedA sgn C) (chartB fixedA sgn C)
      (Tf ρ (chartA fixedA sgn C) (chartB fixedA sgn C) f)

lemma Vf_le_two {x : ℝ} (hx : -(Lc + 1) ≤ x) : Vf x ≤ 2 := by
  unfold Vf
  apply max_le (by norm_num)
  set u := clampR uK (max 0 x) (min Lc (Lc + x))
  have hK := uK_mem
  have hL := Lc_pos; have hQ := Qc_pos; have hH := Hc_pos; have hHL := HL_small
  have hu1 : u ≤ Lc := (min_le_right _ _).trans (min_le_left _ _)
  have hu0 : -1 ≤ u := by
    simp only [u, clampR]
    apply le_min
    · exact le_trans (by norm_num) ((le_max_left 0 x).trans (le_max_right uK _))
    · apply le_min <;> linarith
  have hb : beta ≤ 1 := by unfold beta; norm_num
  have hb0 := beta_pos
  have hq0 : 0 ≤ Qc + Hc * (2 * u - Lc) := by
    have : Hc * (2 * u - Lc) ≥ Hc * (-2 - Lc) := mul_le_mul_of_nonneg_left (by linarith) hH.le
    unfold Hc Qc Lc at *; nlinarith
  have hq1 : Qc + Hc * (2 * u - Lc) ≤ 1 := by
    have : Hc * (2 * u - Lc) ≤ Hc * Lc := mul_le_mul_of_nonneg_left (by linarith) hH.le
    unfold Hc Qc Lc at *; nlinarith
  have hp : u * (Lc - u) ≤ Lc ^ 2 / 4 := by nlinarith [sq_nonneg (2 * u - Lc)]
  have hL2 : Lc ^ 2 / 4 ≤ 2 := by unfold Lc; norm_num
  unfold phiV
  rcases le_total 0 (u * (Lc - u)) with h | h
  · have h4 := mul_le_mul hp hq1 hq0 (by positivity)
    have h5 : beta * (u * (Lc - u) * (Qc + Hc * (2 * u - Lc))) ≤ 1 * (Lc ^ 2 / 4 * 1) :=
      mul_le_mul hb h4 (mul_nonneg h hq0) zero_le_one
    linarith
  · have : u * (Lc - u) * (Qc + Hc * (2 * u - Lc)) ≤ 0 := mul_nonpos_of_nonpos_of_nonneg h hq0
    nlinarith

lemma mem_point_sgn (sgn : ℤ) : Mem (point (sgn * U)) (sgn : ℝ) := by
  have := mem_point (sgn * U)
  rwa [show ((sgn * U : ℤ) : ℝ) / Ur = sgn by push_cast; rw [U_cast]; field_simp [Ur_pos.ne']] at this

lemma cellOK_sound {fixedA : Bool} {sgn : ℤ} (hsgn : sgn = 1 ∨ sgn = -1) {c : Cell}
    (h : cellOK fixedA sgn c = true) : Good fixedA sgn c := by
  intro hs ρ C f hp
  obtain ⟨hρ, hC, hf⟩ := hp
  have hU := Ur_pos
  unfold cellOK at h
  simp only [decide_eq_true_eq] at h
  have hmA : Mem (chartAB fixedA sgn c).1 (chartA fixedA sgn C) := by
    unfold chartAB chartA; cases fixedA <;> simp [mem_point_sgn, hC]
  have hmB : Mem (chartAB fixedA sgn c).2 (chartB fixedA sgn C) := by
    unfold chartAB chartB; cases fixedA <;> simp [mem_point_sgn, hC]
  obtain ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9⟩ := hs
  -- Bounds on the point.
  have hρ0 : 0 ≤ ρ := by
    have := hρ.1; have : (0:ℝ) ≤ c.radius.lo := by exact_mod_cast h1
    nlinarith
  have hρL : ρ ≤ Lc + 1 := by
    have hh : ρ * Ur ≤ (L.hi : ℝ) := hρ.2.trans (by exact_mod_cast h3)
    have := mem_L.2
    unfold L at this hh; simp at this hh
    unfold Ur at *; unfold Lc at *; nlinarith
  have hCa : |C| ≤ 1 := by
    have a1 := hC.1; have a2 := hC.2
    have b1 : (-(U : ℝ)) ≤ c.coord.lo := by exact_mod_cast h4
    have b2 : (c.coord.hi : ℝ) ≤ U := by exact_mod_cast h6
    rw [U_cast] at b1 b2
    rw [abs_le]; constructor <;> nlinarith
  have hAa : |chartA fixedA sgn C| ≤ 1 := by
    unfold chartA; cases fixedA
    · simpa using hCa
    · rcases hsgn with rfl | rfl <;> simp
  have hVa : Vf (ρ * chartA fixedA sgn C) ≤ 2 := by
    apply Vf_le_two
    have := abs_le.1 hAa
    nlinarith
  exact scalarLower_sound hρ hmA hmB hf h7 h9 hVa h

lemma mem_halves {x : Iv} {v : ℝ} (hv : Mem x v) :
    Mem (halves x).1 v ∨ Mem (halves x).2 v := by
  unfold halves
  rcases le_total (v * Ur) (((x.lo + x.hi) / 2 : ℤ) : ℝ) with h | h
  · exact Or.inl ⟨hv.1, h⟩
  · exact Or.inr ⟨h, hv.2⟩

lemma halves_sub {x : Iv} (h : x.lo ≤ x.hi) :
    (x.lo ≤ (halves x).1.hi ∧ (halves x).1.hi ≤ x.hi) ∧ (x.lo ≤ (halves x).2.lo ∧ (halves x).2.lo ≤ x.hi) := by
  unfold halves; simp only
  constructor <;> constructor <;> omega

lemma split_sound {fixedA : Bool} {sgn : ℤ} {c : Cell}
    (h1 : Good fixedA sgn (split c).1) (h2 : Good fixedA sgn (split c).2) : Good fixedA sgn c := by
  intro hs ρ C f hp
  obtain ⟨r1, r2, r3, c1, c2, c3, f1, f2, f3⟩ := hs
  obtain ⟨hρ, hC, hf⟩ := hp
  unfold split at h1 h2
  revert h1 h2
  split <;> intro h1 h2
  · rcases mem_halves hρ with hm | hm
    · exact h1 ⟨by simp only [halves]; omega, by simp only [halves]; omega,
        by simp only [halves]; omega, c1, c2, c3, f1, f2, f3⟩ ρ C f ⟨hm, hC, hf⟩
    · exact h2 ⟨by simp only [halves]; omega, by simp only [halves]; omega,
        by simp only [halves]; omega, c1, c2, c3, f1, f2, f3⟩ ρ C f ⟨hm, hC, hf⟩
  · rcases mem_halves hC with hm | hm
    · exact h1 ⟨r1, r2, r3, by simp only [halves]; omega, by simp only [halves]; omega,
        by simp only [halves]; omega, f1, f2, f3⟩ ρ C f ⟨hρ, hm, hf⟩
    · exact h2 ⟨r1, r2, r3, by simp only [halves]; omega, by simp only [halves]; omega,
        by simp only [halves]; omega, f1, f2, f3⟩ ρ C f ⟨hρ, hm, hf⟩
  · rcases mem_halves hf with hm | hm
    · exact h1 ⟨r1, r2, r3, c1, c2, c3, by simp only [halves]; omega, by simp only [halves]; omega,
        by simp only [halves]; omega⟩ ρ C f ⟨hρ, hC, hm⟩
    · exact h2 ⟨r1, r2, r3, c1, c2, c3, by simp only [halves]; omega, by simp only [halves]; omega,
        by simp only [halves]; omega⟩ ρ C f ⟨hρ, hC, hm⟩

theorem cover_sound {fixedA : Bool} {sgn : ℤ} (hsgn : sgn = 1 ∨ sgn = -1) :
    ∀ n c, cover fixedA sgn n c = true → Good fixedA sgn c := by
  intro n
  induction n with
  | zero => intro c h; simp [cover] at h
  | succ n ih =>
    intro c h
    simp only [cover] at h
    split at h
    · exact cellOK_sound hsgn (by assumption)
    · simp only [Bool.and_eq_true] at h
      exact split_sound (ih _ h.1) (ih _ h.2)

theorem plan_sound {fixedA : Bool} {sgn : ℤ} (hsgn : sgn = 1 ∨ sgn = -1) :
    ∀ (p : Plan) c, coverPlan fixedA sgn p c = true →
      (∀ d ∈ deferred p c, Good fixedA sgn d) → Good fixedA sgn c := by
  intro p
  induction p with
  | leaf => intro c h _; exact cellOK_sound hsgn h
  | defer => intro c _ hd; exact hd c (by simp [deferred])
  | node l r ihl ihr =>
    intro c h hd
    simp only [coverPlan, Bool.and_eq_true] at h
    simp only [deferred, List.mem_append] at hd
    exact split_sound (ihl _ h.1 fun d hm => hd d (Or.inl hm)) (ihr _ h.2 fun d hm => hd d (Or.inr hm))

/-- The certificate for one chart, as checked by the kernel. -/
structure ChartCert (fixedA : Bool) (sgn : ℤ) where
  plan : Plan
  cells : List Cell
  plan_ok : coverPlan fixedA sgn plan root = true
  deferred_eq : deferred plan root = cells
  cells_ok : cells.all (cover fixedA sgn 80) = true

theorem root_good {fixedA : Bool} {sgn : ℤ} (hsgn : sgn = 1 ∨ sgn = -1) (cert : ChartCert fixedA sgn) :
    Good fixedA sgn root := by
  apply plan_sound hsgn cert.plan root cert.plan_ok
  intro d hd
  rw [cert.deferred_eq] at hd
  have := List.all_eq_true.1 cert.cells_ok d hd
  exact cover_sound hsgn 80 d this

lemma root_sub : Sub root := by unfold Sub root L U; norm_num

/-! ## The scaling identity -/

lemma Gf_scale {ρ A B T : ℝ} (hρ : 0 < ρ) :
    Gf (ρ * A) (ρ * B) T - mu * ((ρ * A) ^ 2 + (ρ * B) ^ 2) = ρ ^ 2 * gT ρ A B T := by
  have hW : Wf (ρ * A) (ρ * B) = ρ ^ 2 * (rPw A B / rDen ρ A B) := by
    unfold Wf rPw rDen
    rw [show max (ρ * A) 0 = ρ * max 0 A by rw [max_comm, mul_max_of_nonneg _ _ hρ.le, mul_zero],
      show max (ρ * B) 0 = ρ * max 0 B by rw [max_comm, mul_max_of_nonneg _ _ hρ.le, mul_zero]]
    ring
  unfold Gf gT rFirst rRem rDiff rDshift
  rw [hW, Rf_eq, Rf_eq]
  unfold Kf
  ring_nf

theorem scalar_of_cert (cBn : ChartCert false (-1)) (cBp : ChartCert false 1)
    (cAn : ChartCert true (-1)) (cAp : ChartCert true 1) : ScalarIneq := by
  intro a b T ha hb hT0 hT1
  by_cases h0 : a = 0 ∧ b = 0
  · obtain ⟨rfl, rfl⟩ := h0
    unfold Gf Rf Wf Kf; simp
  set ρ := max |a| |b|
  have hρ : 0 < ρ := by
    rcases not_and_or.1 h0 with h | h
    · exact lt_of_lt_of_le (abs_pos.2 h) (le_max_left _ _)
    · exact lt_of_lt_of_le (abs_pos.2 h) (le_max_right _ _)
  have hρL : ρ ≤ Lc := max_le ha hb
  -- Choose the chart.
  obtain ⟨fixedA, sgn, hsgn, C, hC, hA, hB, cert⟩ :
      ∃ fixedA : Bool, ∃ sgn : ℤ, (sgn = 1 ∨ sgn = -1) ∧ ∃ C : ℝ, |C| ≤ 1 ∧
        ρ * chartA fixedA sgn C = a ∧ ρ * chartB fixedA sgn C = b ∧ Nonempty (ChartCert fixedA sgn) := by
    rcases le_total |b| |a| with hab | hab
    · have hρa : ρ = |a| := max_eq_left hab
      have ha0 : a ≠ 0 := by intro h; rw [h] at hρa; simp at hρa; linarith
      rcases lt_or_gt_of_ne ha0 with hneg | hpos
      · refine ⟨true, -1, Or.inr rfl, b / ρ, ?_, ?_, ?_, ⟨cAn⟩⟩
        · rw [abs_div, abs_of_pos hρ, div_le_one hρ]; exact le_max_right _ _
        · simp [chartA, hρa, abs_of_neg hneg]
        · simp [chartB]; field_simp
      · refine ⟨true, 1, Or.inl rfl, b / ρ, ?_, ?_, ?_, ⟨cAp⟩⟩
        · rw [abs_div, abs_of_pos hρ, div_le_one hρ]; exact le_max_right _ _
        · simp [chartA, hρa, abs_of_pos hpos]
        · simp [chartB]; field_simp
    · have hρb : ρ = |b| := max_eq_right hab
      have hb0 : b ≠ 0 := by intro h; rw [h] at hρb; simp at hρb; linarith
      rcases lt_or_gt_of_ne hb0 with hneg | hpos
      · refine ⟨false, -1, Or.inr rfl, a / ρ, ?_, ?_, ?_, ⟨cBn⟩⟩
        · rw [abs_div, abs_of_pos hρ, div_le_one hρ]; exact le_max_left _ _
        · simp [chartA]; field_simp
        · simp [chartB, hρb, abs_of_neg hneg]
      · refine ⟨false, 1, Or.inl rfl, a / ρ, ?_, ?_, ?_, ⟨cBp⟩⟩
        · rw [abs_div, abs_of_pos hρ, div_le_one hρ]; exact le_max_left _ _
        · simp [chartA]; field_simp
        · simp [chartB, hρb, abs_of_pos hpos]
  obtain ⟨cert⟩ := cert
  set Ar := chartA fixedA sgn C
  set Br := chartB fixedA sgn C
  -- Choose the fraction.
  set Va := Vf (ρ * Ar)
  set Vb := Vf (ρ * Br)
  have hVa : 0 ≤ Va := Vf_nonneg _
  have hVb : 0 ≤ Vb := Vf_nonneg _
  rw [← hA] at hT0; rw [← hB] at hT1
  obtain ⟨f, hf0, hf1, hTf⟩ : ∃ f : ℝ, 0 ≤ f ∧ f ≤ 1 ∧ Tf ρ Ar Br f = T := by
    rcases eq_or_lt_of_le (add_nonneg hVa hVb) with hs | hs
    · refine ⟨0, le_rfl, zero_le_one, ?_⟩
      have : Va = 0 := by linarith
      have : Vb = 0 := by linarith
      unfold Tf; simp only [Va, Vb] at *; linarith
    · refine ⟨(T + Va) / (Va + Vb), div_nonneg (by linarith) hs.le, (div_le_one hs).2 (by linarith), ?_⟩
      unfold Tf; simp only [Va, Vb] at *; field_simp; ring
  -- The point lies in the root cell.
  have hpt : CellPt root ρ C f := by
    have hU := Ur_pos
    have hCb := abs_le.1 hC
    refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩, ⟨?_, ?_⟩⟩
    · show ((0:ℤ):ℝ) ≤ ρ * Ur; push_cast; exact mul_nonneg hρ.le hU.le
    · show ρ * Ur ≤ ((L.hi : ℤ) : ℝ)
      exact (mul_le_mul_of_nonneg_right hρL hU.le).trans mem_L.2
    · show ((-U : ℤ) : ℝ) ≤ C * Ur; push_cast; rw [U_cast]; nlinarith
    · show C * Ur ≤ ((U : ℤ) : ℝ); rw [U_cast]; nlinarith
    · show ((0:ℤ):ℝ) ≤ f * Ur; push_cast; exact mul_nonneg hf0 hU.le
    · show f * Ur ≤ ((U : ℤ) : ℝ); rw [U_cast]; nlinarith
  have hg := root_good hsgn cert root_sub ρ C f hpt
  rw [hTf] at hg
  have hs := Gf_scale (A := Ar) (B := Br) (T := T) hρ
  rw [hA, hB] at hs
  nlinarith [mul_nonneg (sq_nonneg ρ) hg]

end
end BDRS.CR43.Checker
