import CR43Energy

/-!
# The scalar velocity inequality and its expectation form

`ScalarIneq` is the pointwise inequality certified by interval arithmetic. From it, inequality (5)
of the proof follows for any two `c`-centered vectors of oscillation at most `L = 443/200`:
`E_c e^{a-(1+β)b} - e^T E_c e^{a-b} ≥ 10⁻³ E_c(a²+b²)` with `T = β E_c[K(b) - K(a)]`.
-/

namespace BDRS.CR43
open BDRS.Oscillation
open scoped BigOperators
noncomputable section

def Lc : ℝ := 443 / 200
def Qc : ℝ := 5 / 16
def Hc : ℝ := Qc * (381 / 500) / (3 * Lc)
def xi : ℝ := 34 / 25
def om : ℝ := 3 / 125
def pad : ℝ := 1 / 500
def mu : ℝ := 1 / 1000

/-- The kinetic cubic. -/
def Kf (v : ℝ) : ℝ := Qc * v ^ 2 + Hc * v ^ 3
def phiV (u : ℝ) : ℝ := u * (Lc - u) * (Qc + Hc * (2 * u - Lc))
def psiU (u : ℝ) : ℝ := u ^ 2 * (Lc - u) / Lc
def clampR (u lo hi : ℝ) : ℝ := min (max u lo) hi
def Sroot : ℝ := Real.sqrt (Qc ^ 2 + 3 * Hc ^ 2 * Lc ^ 2)
/-- The maximizer of `phiV` on `[0,L]`. -/
def uK : ℝ := (Lc + Hc * Lc ^ 2 / (Qc + Sroot)) / 2
def Vf (x : ℝ) : ℝ := max 0 (beta * phiV (clampR uK (max 0 x) (min Lc (Lc + x))))
def Uf (x : ℝ) : ℝ := max 0 (psiU (clampR (2 * Lc / 3) (max 0 x) (min Lc (Lc + x))))
def E1 (T : ℝ) : ℝ := if T = 0 then 1 else (Real.exp T - 1) / T
def Rf (y : ℝ) : ℝ := Real.exp y - 1 - y
def Wf (a b : ℝ) : ℝ :=
  (om * max a 0 ^ 2 + (1 - om) * max b 0 ^ 2) / (om * Uf a + (1 - om) * Uf b + pad)
def Gf (a b T : ℝ) : ℝ :=
  Rf (a - (1 + beta) * b) - Real.exp T * Rf (a - b) - E1 T * (1 + xi * T) * (beta * (Kf b - Kf a)) +
    xi * T ^ 2 * E1 T * Wf a b

/-- The pointwise inequality certified by the interval computation. -/
def ScalarIneq : Prop :=
  ∀ a b T : ℝ, |a| ≤ Lc → |b| ≤ Lc → -Vf a ≤ T → T ≤ Vf b → mu * (a ^ 2 + b ^ 2) ≤ Gf a b T

lemma Lc_pos : 0 < Lc := by unfold Lc; norm_num
lemma Qc_pos : 0 < Qc := by unfold Qc; norm_num
lemma Hc_pos : 0 < Hc := by unfold Hc Qc Lc; norm_num
lemma HL_small : 3 * Hc * Lc = Qc * (381 / 500) := by unfold Hc Qc Lc; field_simp
lemma beta_pos : 0 < beta := by unfold beta; norm_num

lemma E1_mul (T : ℝ) : T * E1 T = Real.exp T - 1 := by
  unfold E1; split_ifs with h
  · subst h; simp
  · field_simp

lemma E1_pos (T : ℝ) : 0 < E1 T := by
  unfold E1; split_ifs with h
  · norm_num
  · rcases lt_or_gt_of_ne h with h1 | h1
    · exact div_pos_of_neg_of_neg (by linarith [Real.exp_lt_one_iff.2 h1]) h1
    · exact div_pos (by linarith [Real.one_lt_exp_iff.2 h1]) h1

lemma Kf_nonneg {v : ℝ} (hv : |v| ≤ Lc) : 0 ≤ Kf v := by
  have h := abs_le.1 hv
  have hHL := HL_small
  have hH := Hc_pos
  have hQ := Qc_pos
  have : 0 ≤ Qc + Hc * v := by nlinarith
  unfold Kf
  have : Qc * v ^ 2 + Hc * v ^ 3 = v ^ 2 * (Qc + Hc * v) := by ring
  rw [this]; positivity

/-! ## Unimodality of `phiV` -/

lemma Sroot_sq : Sroot ^ 2 = Qc ^ 2 + 3 * Hc ^ 2 * Lc ^ 2 := Real.sq_sqrt (by positivity)
lemma Sroot_ge : Qc ≤ Sroot := by
  rw [show Qc = Real.sqrt (Qc ^ 2) by rw [Real.sqrt_sq Qc_pos.le]]
  exact Real.sqrt_le_sqrt (by nlinarith [Hc_pos, Lc_pos])

/-- `3H(2uK - L) + Q = S`. -/
lemma uK_root : 3 * Hc * (2 * uK - Lc) + Qc = Sroot := by
  have hS := Sroot_sq
  have hQS : 0 < Qc + Sroot := by linarith [Qc_pos, Sroot_ge]
  unfold uK
  field_simp
  nlinarith [hS]

/-- `2 phiV'(u) = (S - 3Hw - Q)(S + 3Hw + Q)/(3H)` with `w = 2u - L`. -/
def dphiV (u : ℝ) : ℝ := (Hc * Lc ^ 2 - 2 * Qc * (2 * u - Lc) - 3 * Hc * (2 * u - Lc) ^ 2) / 2

lemma dphiV_factor (u : ℝ) :
    dphiV u = (Sroot - 3 * Hc * (2 * u - Lc) - Qc) * (Sroot + 3 * Hc * (2 * u - Lc) + Qc) / (6 * Hc) := by
  have hS := Sroot_sq
  have hH := Hc_pos
  unfold dphiV
  field_simp
  nlinarith [hS]

lemma dphiV_nonneg {u : ℝ} (h0 : 0 ≤ u) (hu : u ≤ uK) : 0 ≤ dphiV u := by
  rw [dphiV_factor]
  have hroot := uK_root
  have hH := Hc_pos
  have hS := Sroot_ge
  have hHL := HL_small
  apply div_nonneg _ (by positivity)
  apply mul_nonneg
  · nlinarith
  · nlinarith [Qc_pos]

lemma dphiV_nonpos {u : ℝ} (hu : uK ≤ u) (h1 : u ≤ Lc) : dphiV u ≤ 0 := by
  rw [dphiV_factor]
  have hroot := uK_root
  have hH := Hc_pos
  have hS := Sroot_ge
  have hHL := HL_small
  apply div_nonpos_of_nonpos_of_nonneg _ (by positivity)
  apply mul_nonpos_of_nonpos_of_nonneg
  · nlinarith
  · nlinarith [Qc_pos, Lc_pos]

/-- Simpson's rule is exact for the derivative of a cubic. -/
lemma phiV_diff (u v : ℝ) :
    phiV v - phiV u = (v - u) * (dphiV u + 4 * dphiV ((u + v) / 2) + dphiV v) / 6 := by
  unfold phiV dphiV; ring

lemma uK_mem : 0 ≤ uK ∧ uK ≤ Lc := by
  have hroot := uK_root
  have hS := Sroot_sq
  have hSg := Sroot_ge
  have hH := Hc_pos
  have hL := Lc_pos
  have hHL := HL_small
  have hS2 : Sroot ≤ Qc + 3 * Hc * Lc := by
    have hpos : 0 ≤ Qc + 3 * Hc * Lc := by have := Qc_pos; positivity
    unfold Sroot
    rw [show Qc + 3 * Hc * Lc = Real.sqrt ((Qc + 3 * Hc * Lc) ^ 2) by rw [Real.sqrt_sq hpos]]
    exact Real.sqrt_le_sqrt (by nlinarith [Qc_pos])
  have hw : 2 * uK - Lc = (Sroot - Qc) / (3 * Hc) := by
    field_simp; linarith
  have hw0 : 0 ≤ 2 * uK - Lc := by rw [hw]; exact div_nonneg (by linarith) (by positivity)
  have hw1 : 2 * uK - Lc ≤ Lc := by
    rw [hw, div_le_iff₀ (by positivity)]; linarith
  constructor <;> linarith

lemma phiV_mono {u v : ℝ} (h0 : 0 ≤ u) (huv : u ≤ v) (hv : v ≤ uK) : phiV u ≤ phiV v := by
  have := phiV_diff u v
  have h1 := dphiV_nonneg h0 (by linarith)
  have h2 := dphiV_nonneg (u := (u + v) / 2) (by linarith) (by linarith)
  have h3 := dphiV_nonneg (u := v) (by linarith) hv
  nlinarith [mul_nonneg (sub_nonneg.2 huv) (add_nonneg (add_nonneg h1 (mul_nonneg (by norm_num : (0:ℝ) ≤ 4) h2)) h3)]

lemma phiV_anti {u v : ℝ} (hu : uK ≤ u) (huv : u ≤ v) (hv : v ≤ Lc) : phiV v ≤ phiV u := by
  have := phiV_diff u v
  have h1 := dphiV_nonpos hu (by linarith)
  have h2 := dphiV_nonpos (u := (u + v) / 2) (by linarith) (by linarith)
  have h3 := dphiV_nonpos (u := v) (by linarith) hv
  nlinarith [mul_nonneg (sub_nonneg.2 huv) (neg_nonneg.2 (add_nonpos (add_nonpos h1
    (mul_nonpos_of_nonneg_of_nonpos (by norm_num : (0:ℝ) ≤ 4) h2)) h3))]

/-- The clamp of the peak maximizes a unimodal function over an interval. -/
lemma phiV_le_clamp {lo hi u : ℝ} (hlo : 0 ≤ lo) (hhi : hi ≤ Lc) (hu1 : lo ≤ u) (hu2 : u ≤ hi) :
    phiV u ≤ phiV (clampR uK lo hi) := by
  unfold clampR
  rcases le_total uK lo with h | h
  · rw [max_eq_right h, min_eq_left (by linarith)]
    exact phiV_anti (by linarith) hu1 (by linarith)
  · rw [max_eq_left h]
    rcases le_total uK hi with h' | h'
    · rw [min_eq_left h']
      rcases le_total u uK with h'' | h''
      · exact phiV_mono (by linarith) h'' le_rfl
      · exact phiV_anti le_rfl h'' (by linarith)
    · rw [min_eq_right h']
      exact phiV_mono (by linarith) hu2 h'

lemma psiU_le_clamp {lo hi u : ℝ} (hlo : 0 ≤ lo) (hhi : hi ≤ Lc) (hu1 : lo ≤ u) (hu2 : u ≤ hi) :
    psiU u ≤ psiU (clampR (2 * Lc / 3) lo hi) := by
  have hL := Lc_pos
  -- psiU v - psiU u = (v-u)(L(u+v) - u² - uv - v²)/L
  have key : ∀ x y : ℝ, psiU y - psiU x = (y - x) * (Lc * (x + y) - x ^ 2 - x * y - y ^ 2) / Lc := by
    intro x y; unfold psiU; field_simp; ring
  have mono : ∀ x y, 0 ≤ x → x ≤ y → y ≤ 2 * Lc / 3 → psiU x ≤ psiU y := by
    intro x y hx hxy hy
    have := key x y
    have : 0 ≤ (y - x) * (Lc * (x + y) - x ^ 2 - x * y - y ^ 2) / Lc :=
      div_nonneg (mul_nonneg (by linarith) (by nlinarith)) hL.le
    linarith
  have anti : ∀ x y, 2 * Lc / 3 ≤ x → x ≤ y → y ≤ Lc → psiU y ≤ psiU x := by
    intro x y hx hxy hy
    have := key x y
    have : (y - x) * (Lc * (x + y) - x ^ 2 - x * y - y ^ 2) / Lc ≤ 0 :=
      div_nonpos_of_nonpos_of_nonneg (mul_nonpos_of_nonneg_of_nonpos (by linarith) (by nlinarith)) hL.le
    linarith
  unfold clampR
  rcases le_total (2 * Lc / 3) lo with h | h
  · rw [max_eq_right h, min_eq_left (by linarith)]
    exact anti _ _ h hu1 (by linarith)
  · rw [max_eq_left h]
    rcases le_total (2 * Lc / 3) hi with h' | h'
    · rw [min_eq_left h']
      rcases le_total u (2 * Lc / 3) with h'' | h''
      · exact mono _ _ (by linarith) h'' le_rfl
      · exact anti _ _ le_rfl h'' (by linarith)
    · rw [min_eq_right h']
      exact mono _ _ (by linarith) hu2 h'

/-! ## Chord bounds for centered vectors -/

variable {J : Type*} [Fintype J] [Nonempty J]

lemma centered_facts {c v : J → ℝ} (hc : ∀ j, 0 < c j) (hcs : ∑ j, c j = 1)
    (hv0 : ∑ j, c j * v j = 0) (hosc : osc v ≤ Lc) :
    ∃ u, 0 ≤ u ∧ u ≤ Lc ∧ (∀ k, u - Lc ≤ v k ∧ v k ≤ u) ∧
      ∀ j, max 0 (v j) ≤ u ∧ u ≤ min Lc (Lc + v j) := by
  obtain ⟨jM, _, hM⟩ := Finset.exists_max_image Finset.univ v Finset.univ_nonempty
  have hm : wmean c v = 0 := hv0
  have hab : ∀ j, |v j| ≤ osc v := abs_le_osc_of_mean_zero hc hcs hm
  have hu0 : 0 ≤ v jM := by
    by_contra h; push_neg at h
    have : ∑ j, c j * v j < 0 := Finset.sum_neg (fun j _ => mul_neg_of_pos_of_neg (hc j)
      (lt_of_le_of_lt (hM j (Finset.mem_univ _)) h)) Finset.univ_nonempty
    linarith
  refine ⟨v jM, hu0, ?_, fun k => ⟨?_, hM k (Finset.mem_univ _)⟩, fun j => ⟨?_, ?_⟩⟩
  · linarith [(abs_le.1 (hab jM)).2]
  · linarith [difference_le_osc v jM k]
  · exact max_le hu0 (hM j (Finset.mem_univ _))
  · apply le_min
    · linarith [(abs_le.1 (hab jM)).2]
    · linarith [difference_le_osc v jM j]

lemma Kf_chord {α v : ℝ} (hα : -Lc ≤ α) (hαv : α ≤ v) (hv : v ≤ α + Lc) (hγ : α + Lc ≤ Lc) :
    Lc * Kf v ≤ (α + Lc - v) * Kf α + (v - α) * Kf (α + Lc) := by
  have hid : (α + Lc - v) * Kf α + (v - α) * Kf (α + Lc) - Lc * Kf v =
      Lc * (v - α) * (α + Lc - v) * (Qc + Hc * (α + (α + Lc) + v)) := by unfold Kf; ring
  have hH := Hc_pos
  have hHL := HL_small
  have hQ := Qc_pos
  have hL := Lc_pos
  have : 0 ≤ Qc + Hc * (α + (α + Lc) + v) := by nlinarith
  have : 0 ≤ Lc * (v - α) * (α + Lc - v) * (Qc + Hc * (α + (α + Lc) + v)) := by
    apply mul_nonneg (mul_nonneg (mul_nonneg hL.le (by linarith)) (by linarith)) this
  linarith

lemma mean_Kf_le {c v : J → ℝ} (hc : ∀ j, 0 < c j) (hcs : ∑ j, c j = 1)
    (hv0 : ∑ j, c j * v j = 0) (hosc : osc v ≤ Lc) (j : J) :
    beta * ∑ k, c k * Kf (v k) ≤ Vf (v j) := by
  obtain ⟨u, hu0, huL, hk, hj⟩ := centered_facts hc hcs hv0 hosc
  have hL := Lc_pos
  have hsum : Lc * ∑ k, c k * Kf (v k) ≤ u * Kf (u - Lc) + (Lc - u) * Kf u := by
    have hpt : ∀ k, Lc * (c k * Kf (v k)) ≤
        c k * ((u - v k) * Kf (u - Lc) + (v k - (u - Lc)) * Kf u) := by
      intro k
      have := Kf_chord (α := u - Lc) (v := v k) (by linarith) (hk k).1 (by linarith [(hk k).2])
        (by linarith)
      rw [show u - Lc + Lc = u by ring] at this
      nlinarith [hc k, mul_le_mul_of_nonneg_left this (hc k).le]
    calc Lc * ∑ k, c k * Kf (v k) = ∑ k, Lc * (c k * Kf (v k)) := by rw [Finset.mul_sum]
      _ ≤ ∑ k, c k * ((u - v k) * Kf (u - Lc) + (v k - (u - Lc)) * Kf u) :=
          Finset.sum_le_sum fun k _ => hpt k
      _ = u * Kf (u - Lc) + (Lc - u) * Kf u := by
          have e : ∀ k, c k * ((u - v k) * Kf (u - Lc) + (v k - (u - Lc)) * Kf u) =
              (u * Kf (u - Lc) + (Lc - u) * Kf u) * c k + (Kf u - Kf (u - Lc)) * (c k * v k) := by
            intro k; ring
          simp_rw [e]
          rw [Finset.sum_add_distrib, ← Finset.mul_sum, ← Finset.mul_sum, hcs, hv0]; ring
  have hphi : u * Kf (u - Lc) + (Lc - u) * Kf u = Lc * phiV u := by unfold Kf phiV; ring
  rw [hphi] at hsum
  have hle : ∑ k, c k * Kf (v k) ≤ phiV u := le_of_mul_le_mul_left hsum hL
  have hcl := phiV_le_clamp (lo := max 0 (v j)) (hi := min Lc (Lc + v j)) (le_max_left _ _)
    (min_le_left _ _) (hj j).1 (hj j).2
  unfold Vf
  exact le_max_of_le_right (by nlinarith [beta_pos])

lemma mean_possq_le {c v : J → ℝ} (hc : ∀ j, 0 < c j) (hcs : ∑ j, c j = 1)
    (hv0 : ∑ j, c j * v j = 0) (hosc : osc v ≤ Lc) (j : J) :
    ∑ k, c k * max (v k) 0 ^ 2 ≤ Uf (v j) := by
  obtain ⟨u, hu0, huL, hk, hj⟩ := centered_facts hc hcs hv0 hosc
  have hL := Lc_pos
  have hpt : ∀ k, max (v k) 0 ^ 2 ≤ (v k - u + Lc) * u ^ 2 / Lc := by
    intro k
    rw [le_div_iff₀ hL]
    rcases le_total (v k) 0 with h | h
    · rw [max_eq_right h]; nlinarith [(hk k).1, sq_nonneg u]
    · rw [max_eq_left h]
      have := (hk k).2
      nlinarith [mul_nonneg h (sub_nonneg.2 this), mul_nonneg hu0 (sub_nonneg.2 huL)]
  have hsum : ∑ k, c k * max (v k) 0 ^ 2 ≤ psiU u := by
    calc ∑ k, c k * max (v k) 0 ^ 2 ≤ ∑ k, c k * ((v k - u + Lc) * u ^ 2 / Lc) :=
          Finset.sum_le_sum fun k _ => mul_le_mul_of_nonneg_left (hpt k) (hc k).le
      _ = psiU u := by
          have e : ∀ k, c k * ((v k - u + Lc) * u ^ 2 / Lc) =
              (c k * v k) * (u ^ 2 / Lc) + c k * ((Lc - u) * u ^ 2 / Lc) := by
            intro k; ring
          simp_rw [e]
          rw [Finset.sum_add_distrib, ← Finset.sum_mul, ← Finset.sum_mul, hv0, hcs]
          unfold psiU; ring
  have hcl := psiU_le_clamp (lo := max 0 (v j)) (hi := min Lc (Lc + v j)) (le_max_left _ _)
    (min_le_left _ _) (hj j).1 (hj j).2
  unfold Uf
  exact le_max_of_le_right (by linarith)

/-- Inequality (5) from the certified scalar inequality. -/
theorem velocity_ineq (hS : ScalarIneq) {c a b : J → ℝ} (hc : ∀ j, 0 < c j)
    (hcs : ∑ j, c j = 1) (ha0 : ∑ j, c j * a j = 0) (hb0 : ∑ j, c j * b j = 0)
    (hoa : osc a ≤ Lc) (hob : osc b ≤ Lc) :
    mu * ∑ j, c j * (a j ^ 2 + b j ^ 2) ≤
      ∑ j, c j * Real.exp (a j - (1 + beta) * b j) -
        Real.exp (beta * ∑ j, c j * (Kf (b j) - Kf (a j))) * ∑ j, c j * Real.exp (a j - b j) := by
  set T := beta * ∑ j, c j * (Kf (b j) - Kf (a j))
  have habsa : ∀ j, |a j| ≤ Lc := fun j => (abs_le_osc_of_mean_zero hc hcs ha0 j).trans hoa
  have habsb : ∀ j, |b j| ≤ Lc := fun j => (abs_le_osc_of_mean_zero hc hcs hb0 j).trans hob
  have hKa : 0 ≤ ∑ j, c j * Kf (a j) :=
    Finset.sum_nonneg fun j _ => mul_nonneg (hc j).le (Kf_nonneg (habsa j))
  have hKb : 0 ≤ ∑ j, c j * Kf (b j) :=
    Finset.sum_nonneg fun j _ => mul_nonneg (hc j).le (Kf_nonneg (habsb j))
  have hTsplit : T = beta * ∑ j, c j * Kf (b j) - beta * ∑ j, c j * Kf (a j) := by
    simp only [T]; rw [← mul_sub, ← Finset.sum_sub_distrib]
    congr 1; apply Finset.sum_congr rfl; intro j _; ring
  have hb := beta_pos
  have hTup : ∀ j, T ≤ Vf (b j) := fun j => by
    have := mean_Kf_le hc hcs hb0 hob j; rw [hTsplit]; nlinarith
  have hTlo : ∀ j, -Vf (a j) ≤ T := fun j => by
    have := mean_Kf_le hc hcs ha0 hoa j; rw [hTsplit]; nlinarith
  -- The weight W has mean at most one.
  set D := om * ∑ j, c j * max (a j) 0 ^ 2 + (1 - om) * ∑ j, c j * max (b j) 0 ^ 2 + pad
  have hom : 0 < om := by unfold om; norm_num
  have hom1 : 0 < 1 - om := by unfold om; norm_num
  have hpad : 0 < pad := by unfold pad; norm_num
  have hD : 0 < D := by
    have h1 : 0 ≤ ∑ j, c j * max (a j) 0 ^ 2 := Finset.sum_nonneg fun j _ => mul_nonneg (hc j).le (sq_nonneg _)
    have h2 : 0 ≤ ∑ j, c j * max (b j) 0 ^ 2 := Finset.sum_nonneg fun j _ => mul_nonneg (hc j).le (sq_nonneg _)
    positivity
  have hW : ∑ j, c j * Wf (a j) (b j) ≤ 1 := by
    have hpt : ∀ j, Wf (a j) (b j) ≤ (om * max (a j) 0 ^ 2 + (1 - om) * max (b j) 0 ^ 2) / D := by
      intro j
      unfold Wf
      apply div_le_div_of_nonneg_left (by positivity) hD
      have := mean_possq_le hc hcs ha0 hoa j
      have := mean_possq_le hc hcs hb0 hob j
      nlinarith
    calc ∑ j, c j * Wf (a j) (b j)
        ≤ ∑ j, c j * ((om * max (a j) 0 ^ 2 + (1 - om) * max (b j) 0 ^ 2) / D) :=
          Finset.sum_le_sum fun j _ => mul_le_mul_of_nonneg_left (hpt j) (hc j).le
      _ = (om * ∑ j, c j * max (a j) 0 ^ 2 + (1 - om) * ∑ j, c j * max (b j) 0 ^ 2) / D := by
          rw [Finset.mul_sum, Finset.mul_sum, ← Finset.sum_add_distrib, Finset.sum_div]
          apply Finset.sum_congr rfl; intro j _; ring
      _ = (D - pad) / D := by simp only [D]; ring_nf
      _ ≤ 1 := by rw [div_le_one hD]; linarith
  -- Sum the pointwise inequality.
  have hpt : ∀ j, c j * (mu * (a j ^ 2 + b j ^ 2)) ≤ c j * Gf (a j) (b j) T := fun j =>
    mul_le_mul_of_nonneg_left (hS _ _ _ (habsa j) (habsb j) (hTlo j) (hTup j)) (hc j).le
  have hsum := Finset.sum_le_sum fun j (_ : j ∈ Finset.univ) => hpt j
  have hE : ∑ j, c j * Gf (a j) (b j) T =
      (∑ j, c j * Real.exp (a j - (1 + beta) * b j) - Real.exp T * ∑ j, c j * Real.exp (a j - b j)) +
        (Real.exp T - 1 - T * E1 T) - xi * T * (T * E1 T) +
        xi * T ^ 2 * E1 T * ∑ j, c j * Wf (a j) (b j) := by
    unfold Gf Rf
    have e : ∀ j, c j * (Real.exp (a j - (1 + beta) * b j) - 1 - (a j - (1 + beta) * b j) -
        Real.exp T * (Real.exp (a j - b j) - 1 - (a j - b j)) -
        E1 T * (1 + xi * T) * (beta * (Kf (b j) - Kf (a j))) + xi * T ^ 2 * E1 T * Wf (a j) (b j)) =
        c j * Real.exp (a j - (1 + beta) * b j) - Real.exp T * (c j * Real.exp (a j - b j)) +
        (Real.exp T - 1) * c j - (1 - Real.exp T) * (c j * a j) +
        ((1 + beta) - Real.exp T) * (c j * b j) -
        E1 T * (1 + xi * T) * (beta * (c j * (Kf (b j) - Kf (a j)))) +
        xi * T ^ 2 * E1 T * (c j * Wf (a j) (b j)) := by intro j; ring
    simp_rw [e]
    simp only [Finset.sum_add_distrib, Finset.sum_sub_distrib, ← Finset.mul_sum, ← Finset.sum_mul]
    rw [hcs, ha0, hb0]
    have hT : beta * ∑ j, c j * (Kf (b j) - Kf (a j)) = T := rfl
    rw [show E1 T * (1 + xi * T) * (beta * ∑ j, c j * (Kf (b j) - Kf (a j))) =
      E1 T * (1 + xi * T) * T by rw [hT]]
    ring
  rw [hE, E1_mul] at hsum
  have hT2 : 0 ≤ xi * T ^ 2 * E1 T := by
    have := E1_pos T; have : 0 < xi := by unfold xi; norm_num
    positivity
  have hlast : xi * T ^ 2 * E1 T * ∑ j, c j * Wf (a j) (b j) ≤ xi * T ^ 2 * E1 T :=
    by nlinarith [mul_le_mul_of_nonneg_left hW hT2]
  have hxi : xi * T * (Real.exp T - 1) = xi * T ^ 2 * E1 T := by rw [← E1_mul]; ring
  have hmu : ∑ j, c j * (mu * (a j ^ 2 + b j ^ 2)) = mu * ∑ j, c j * (a j ^ 2 + b j ^ 2) := by
    rw [Finset.mul_sum]; apply Finset.sum_congr rfl; intro j _; ring
  rw [hmu] at hsum
  linarith

end
end BDRS.CR43
