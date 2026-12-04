import CR43Secant

/-!
# Soundness of the cell evaluation

If `scalarLower radius a b fr ≥ 0`, then for every point `(ρ, A, B, f)` of the cell the scalar
function `gT ρ A B T` is nonnegative at `T = (1-f)(-V(ρA)) + f V(ρB)`.
-/

namespace BDRS.CR43

/-- The scalar function divided by `ρ²`, as evaluated by the checker. -/
noncomputable def rFirst (ρ A B : ℝ) : ℝ :=
  (A - (1 + beta) * B) ^ 2 * E2 (ρ * (A - (1 + beta) * B)) - mu * (A ^ 2 + B ^ 2)
noncomputable def rRem (ρ A B : ℝ) : ℝ := (A - B) ^ 2 * E2 (ρ * (A - B))
noncomputable def rDiff (ρ A B : ℝ) : ℝ :=
  beta * (B ^ 2 * (Qc + Hc * (ρ * B)) - A ^ 2 * (Qc + Hc * (ρ * A)))
noncomputable def rDen (ρ A B : ℝ) : ℝ := om * Uf (ρ * A) + (1 - om) * Uf (ρ * B) + pad
noncomputable def rPw (A B : ℝ) : ℝ := om * max 0 A ^ 2 + (1 - om) * max 0 B ^ 2
noncomputable def rDshift (ρ A B : ℝ) : ℝ := xi * (rPw A B / rDen ρ A B)
noncomputable def gT (ρ A B T : ℝ) : ℝ :=
  rFirst ρ A B - Real.exp T * rRem ρ A B - rDiff ρ A B * (E1 T * (1 + xi * T)) +
    rDshift ρ A B * (T ^ 2 * E1 T)
noncomputable def Tf (ρ A B f : ℝ) : ℝ := (1 - f) * -Vf (ρ * A) + f * Vf (ρ * B)

lemma E2_nonneg (t : ℝ) : 0 ≤ E2 t := by
  rw [E2_integral]
  apply intervalIntegral.integral_nonneg (by norm_num)
  intro s hs; exact mul_nonneg (by linarith [hs.2]) (Real.exp_pos _).le

lemma Vf_nonneg (x : ℝ) : 0 ≤ Vf x := le_max_left _ _
lemma Uf_nonneg (x : ℝ) : 0 ≤ Uf x := le_max_left _ _

end BDRS.CR43

namespace BDRS.CR43.Checker
open BDRS.CR43
noncomputable section

/-! ## Constants -/

lemma mem_L : Mem L Lc := by unfold Mem L Lc Ur; norm_num
lemma mem_BETA : Mem BETA beta := by unfold Mem BETA beta Ur; norm_num
lemma mem_QUAD : Mem QUAD Qc := by unfold Mem QUAD Qc Ur; norm_num
lemma mem_CUBIC : Mem CUBIC Hc := by unfold Mem CUBIC Hc Qc Lc Ur; norm_num
lemma mem_SHIFT : Mem SHIFT xi := by unfold Mem SHIFT xi Ur; norm_num
lemma mem_MIXA : Mem MIXA om := by unfold Mem MIXA om Ur; norm_num
lemma mem_MIXB : Mem MIXB (1 - om) := by unfold Mem MIXB om Ur; norm_num
lemma mem_PAD : Mem PAD pad := by unfold Mem PAD pad Ur; norm_num
lemma mem_MARGIN : Mem MARGIN mu := by unfold Mem MARGIN mu Ur; norm_num
lemma mem_ONEBETA : Mem ONEBETA (1 + beta) := mem_add mem_ONE mem_BETA
lemma mem_PSPEAK : Mem PSPEAK (2 * Lc / 3) := by unfold Mem PSPEAK Lc Ur; norm_num

def s1 : ℝ := 10668908439939143441557 / 31250000000000000000000
def s2 : ℝ := s1 + 1 / 10 ^ 25

lemma Sroot_bounds : s1 ≤ Sroot ∧ Sroot ≤ s2 := by
  have hS2 : Qc ^ 2 + 3 * Hc ^ 2 * Lc ^ 2 = Qc ^ 2 + 3 * Hc ^ 2 * Lc ^ 2 := rfl
  unfold Sroot
  constructor
  · rw [show s1 = Real.sqrt (s1 ^ 2) by rw [Real.sqrt_sq (by unfold s1; norm_num)]]
    exact Real.sqrt_le_sqrt (by unfold s1 Hc Qc Lc; norm_num)
  · rw [show s2 = Real.sqrt (s2 ^ 2) by rw [Real.sqrt_sq (by unfold s2 s1; norm_num)]]
    exact Real.sqrt_le_sqrt (by unfold s2 s1 Hc Qc Lc; norm_num)

lemma mem_PEAK : Mem PEAK uK := by
  obtain ⟨h1, h2⟩ := Sroot_bounds
  have hQ := Qc_pos; have hH := Hc_pos; have hL := Lc_pos
  have hs1 : 0 < s1 := by unfold s1; norm_num
  have hlo : (Lc + Hc * Lc ^ 2 / (Qc + s2)) / 2 ≤ uK := by
    unfold uK
    have : Hc * Lc ^ 2 / (Qc + s2) ≤ Hc * Lc ^ 2 / (Qc + Sroot) :=
      div_le_div_of_nonneg_left (by positivity) (by linarith) (by linarith)
    linarith
  have hhi : uK ≤ (Lc + Hc * Lc ^ 2 / (Qc + s1)) / 2 := by
    unfold uK
    have : Hc * Lc ^ 2 / (Qc + Sroot) ≤ Hc * Lc ^ 2 / (Qc + s1) :=
      div_le_div_of_nonneg_left (by positivity) (by linarith) (by linarith)
    linarith
  have hU := Ur_pos
  unfold Mem PEAK
  constructor
  · refine le_trans ?_ (mul_le_mul_of_nonneg_right hlo hU.le)
    unfold Hc Lc Qc s2 s1 Ur; norm_num
  · refine le_trans (mul_le_mul_of_nonneg_right hhi hU.le) ?_
    unfold Hc Lc Qc s1 Ur; norm_num

/-! ## Series over intervals -/

lemma serOK_abs {x : Iv} {t : ℝ} (hx : Mem x t) (h : serOK x = true) :
    |x.lo| ≤ 7 * U ∧ |x.hi| ≤ 7 * U := by
  unfold serOK at h
  simp only [Bool.and_eq_true, decide_eq_true_eq] at h
  have hle : x.lo ≤ x.hi := by
    have := hx.1.trans hx.2; exact_mod_cast this
  exact ⟨abs_le.2 ⟨h.1, by linarith [h.2]⟩, abs_le.2 ⟨by linarith [h.1], h.2⟩⟩

lemma mem_series0 {x : Iv} {t : ℝ} (hx : Mem x t) (h : serOK x = true) :
    Mem (series0 x) (Real.exp t) := by
  obtain ⟨hlo, hhi⟩ := serOK_abs hx h
  have a := (mem_seriesAt hlo).1
  have b := (mem_seriesAt hhi).1
  have hU := Ur_pos
  unfold series0 Mem
  exact ⟨a.1.trans (mul_le_mul_of_nonneg_right (Real.exp_le_exp.2 (mem_lo_le hx)) hU.le),
    (mul_le_mul_of_nonneg_right (Real.exp_le_exp.2 (mem_le_hi hx)) hU.le).trans b.2⟩

lemma mem_series1 {x : Iv} {t : ℝ} (hx : Mem x t) (h : serOK x = true) :
    Mem (series1 x) (E1 t) := by
  obtain ⟨hlo, hhi⟩ := serOK_abs hx h
  have a := (mem_seriesAt hlo).2.1
  have b := (mem_seriesAt hhi).2.1
  have hU := Ur_pos
  unfold series1 Mem
  exact ⟨a.1.trans (mul_le_mul_of_nonneg_right (E1_mono (mem_lo_le hx)) hU.le),
    (mul_le_mul_of_nonneg_right (E1_mono (mem_le_hi hx)) hU.le).trans b.2⟩

lemma mem_series2 {x : Iv} {t : ℝ} (hx : Mem x t) (h : serOK x = true) :
    Mem (series2 x) (E2 t) := by
  obtain ⟨hlo, hhi⟩ := serOK_abs hx h
  have a := (mem_seriesAt hlo).2.2
  have b := (mem_seriesAt hhi).2.2
  have hU := Ur_pos
  unfold series2 Mem
  exact ⟨a.1.trans (mul_le_mul_of_nonneg_right (E2_mono (mem_lo_le hx)) hU.le),
    (mul_le_mul_of_nonneg_right (E2_mono (mem_le_hi hx)) hU.le).trans b.2⟩

/-! ## Maxima -/

lemma mem_clampIv {x peak : Iv} {xv pv : ℝ} (hx : Mem x xv) (hp : Mem peak pv) :
    Mem (clampIv x peak) (clampR pv (max 0 xv) (min Lc (Lc + xv))) := by
  unfold clampIv clampR
  exact mem_imin (mem_imax hp (mem_imax mem_ZERO hx)) (mem_imin mem_L (mem_add mem_L hx))

lemma mem_maxKinetic {x : Iv} {xv : ℝ} (hx : Mem x xv) : Mem (maxKinetic x) (Vf xv) := by
  have hu := mem_clampIv hx mem_PEAK
  unfold maxKinetic Vf phiV
  exact mem_imax mem_ZERO (mem_mul mem_BETA (mem_mul (mem_mul hu (mem_sub mem_L hu))
    (mem_add mem_QUAD (mem_mul mem_CUBIC (mem_sub (mem_mul mem_TWO hu) mem_L)))))

lemma mem_maxPosSq {x : Iv} {xv : ℝ} (hx : Mem x xv) : Mem (maxPosSq x) (Uf xv) := by
  have hu := mem_clampIv hx mem_PSPEAK
  unfold maxPosSq Uf psiU
  exact mem_imax mem_ZERO (mem_dv (mem_mul (mem_sq hu) (mem_sub mem_L hu)) mem_L
    (by unfold L; norm_num))

/-! ## Blending -/

lemma mem_blendAt {lower upper : Iv} {lv uv : ℝ} (hl : Mem lower lv) (hu : Mem upper uv) (c : ℤ) :
    Mem (blendAt lower upper c) ((1 - c / Ur) * lv + c / Ur * uv) :=
  mem_add (mem_mul (mem_sub mem_ONE (mem_point c)) hl) (mem_mul (mem_point c) hu)

lemma mem_blend {lower upper fr : Iv} {lv uv f : ℝ} (hl : Mem lower lv) (hu : Mem upper uv)
    (hle : lv ≤ uv) (hf : Mem fr f) : Mem (blend lower upper fr) ((1 - f) * lv + f * uv) := by
  have hU := Ur_pos
  have h0 := mem_blendAt hl hu fr.lo
  have h1 := mem_blendAt hl hu fr.hi
  have hf0 : (fr.lo : ℝ) / Ur ≤ f := mem_lo_le hf
  have hf1 : f ≤ (fr.hi : ℝ) / Ur := mem_le_hi hf
  unfold blend Mem
  constructor
  · refine h0.1.trans (mul_le_mul_of_nonneg_right ?_ hU.le)
    nlinarith
  · refine (mul_le_mul_of_nonneg_right ?_ hU.le).trans h1.2
    nlinarith

/-! ## The precomputed cell data -/

lemma mem_pre {radius a b : Iv} {ρ A B : ℝ} (hρ : Mem radius ρ) (hA : Mem a A) (hB : Mem b B)
    (hok : (pre radius a b).ok = true) :
    Mem (pre radius a b).va (Vf (ρ * A)) ∧ Mem (pre radius a b).vb (Vf (ρ * B)) ∧
      Mem (pre radius a b).first (rFirst ρ A B) ∧ Mem (pre radius a b).rem (rRem ρ A B) ∧
      Mem (pre radius a b).diff (rDiff ρ A B) ∧ Mem (pre radius a b).dshift (rDshift ρ A B) := by
  simp only [pre, Bool.and_eq_true, decide_eq_true_eq] at hok ⊢
  obtain ⟨⟨hrz, hrs⟩, hden⟩ := hok
  have hz := mem_sub hA (mem_mul mem_ONEBETA hB)
  have hs := mem_sub hA hB
  have hoa := mem_mul hρ hA
  have hob := mem_mul hρ hB
  have hdenm := mem_add (mem_add (mem_mul mem_MIXA (mem_maxPosSq hoa))
    (mem_mul mem_MIXB (mem_maxPosSq hob))) mem_PAD
  refine ⟨mem_maxKinetic hoa, mem_maxKinetic hob, ?_, ?_, ?_, ?_⟩
  · exact mem_sub (mem_mul (mem_sq hz) (mem_series2 (mem_mul hρ hz) hrz))
      (mem_mul mem_MARGIN (mem_add (mem_sq hA) (mem_sq hB)))
  · exact mem_mul (mem_sq hs) (mem_series2 (mem_mul hρ hs) hrs)
  · exact mem_mul mem_BETA (mem_sub (mem_mul (mem_sq hB) (mem_add mem_QUAD (mem_mul mem_CUBIC hob)))
      (mem_mul (mem_sq hA) (mem_add mem_QUAD (mem_mul mem_CUBIC hoa))))
  · exact mem_mul mem_SHIFT (mem_dv (mem_add (mem_mul mem_MIXA (mem_sq (mem_imax mem_ZERO hA)))
      (mem_mul mem_MIXB (mem_sq (mem_imax mem_ZERO hB)))) hdenm hden)

lemma evalAt_le {p : Pre} {ρ A B T : ℝ} {arg : Iv} (hf : Mem p.first (rFirst ρ A B))
    (hr : Mem p.rem (rRem ρ A B)) (hd : Mem p.diff (rDiff ρ A B)) (hs : Mem p.dshift (rDshift ρ A B))
    (harg : Mem arg T) (hok : serOK arg = true) : (evalAt p arg : ℝ) ≤ gT ρ A B T * Ur := by
  have h1 := mem_series1 harg hok
  have h0 := mem_series0 harg hok
  have := mem_add (mem_sub (mem_sub hf (mem_mul h0 hr))
    (mem_mul hd (mem_mul h1 (mem_add mem_ONE (mem_mul mem_SHIFT harg)))))
    (mem_mul hs (mem_mul (mem_sq harg) h1))
  unfold evalAt gT
  exact this.1

end
end BDRS.CR43.Checker
