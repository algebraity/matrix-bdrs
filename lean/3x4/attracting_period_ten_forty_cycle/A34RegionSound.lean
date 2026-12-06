import A34StepSound
import A34Bulk

/-! # Soundness of the region bound on the plateau error -/

namespace BDRS.A34
noncomputable section
open Iv
attribute [local irreducible] U

def indR (m i : Fin 3) : ℝ := if i = m then 1 else 0
def platArgR (m i : Fin 3) : ℝ := hR * (bR i - indR m i) / rR i
def AccPlat (m i : Fin 3) : ℝ := -Real.log (1 - platArgR m i)
/-- The plateau error of the exact acceleration, normalized against row 2. -/
def deltaS (σ : E4) (m k : Fin 3) : ℝ :=
  (AccS σ m k - AccPlat m k) - (AccS σ m 2 - AccPlat m 2)

lemma mem_ind (m i : Fin 3) : Mem (ind (decide (i = m))) (indR m i) := by
  unfold ind indR; split_ifs with h1 h2 h2 <;> simp_all [mem_one, mem_zero]

lemma mem_platArg (m i : Fin 3) : Mem (platArg m i) (platArgR m i) :=
  mem_dvi (mem_mul mem_h (mem_sub (mem_b i) (mem_ind m i))) (mem_r i) (rIv_pos i)

lemma mem_platPhi (m i : Fin 3) : Mem (platPhi m i) (1 - platArgR m i) :=
  mem_sub mem_one (mem_platArg m i)

lemma platPhi_pos (m i : Fin 3) : 0 < (platPhi m i).lo := by
  fin_cases m <;> fin_cases i <;> decide +kernel

lemma PhiS_pos (σ : E4) (m i : Fin 3) : 0 < PhiS σ m i := by
  unfold PhiS
  rw [← rowDen_referenced (xOf σ) (vOf σ) m i]
  exact div_pos (mul_pos (rowDen_q_pos _ _ i) (Real.exp_pos _)) (rR_pos i)

/-- Real forms of the dependency-free pieces. -/
def Gm1R (d w : Fin 3 → ℝ) (j : Fin 3) : ℝ :=
  (etaR (fun l => d l - w l) j - 2 * etaR d j - etaR d j * etaR d j) /
    ((1 + etaR d j) * (1 + etaR d j))

lemma Gm1R_eq (d w : Fin 3 → ℝ) (j : Fin 3) : Gm1R d w j = GR d w j - 1 := by
  have : 0 < 1 + etaR d j := by unfold etaR leakR; positivity
  unfold Gm1R GR; field_simp; ring

def PdevR (m : Fin 3) (d w : Fin 3 → ℝ) (i : Fin 3) : ℝ :=
  if i = m then
    (Real.exp (d (oAi m)) * (1 / Real.exp (w (oAi m))) + Real.exp (d (oBi m)) * (1 / Real.exp (w (oBi m)))
      - 2 * (Real.exp (d (oAi m)) + Real.exp (d (oBi m)))
      - (Real.exp (d (oAi m)) + Real.exp (d (oBi m))) * (Real.exp (d (oAi m)) + Real.exp (d (oBi m)))) /
      (ZR d * ZR d)
  else PR d w i

lemma sum3_ref (g : Fin 3 → ℝ) (m : Fin 3) : g 0 + g 1 + g 2 = g m + g (oAi m) + g (oBi m) := by
  fin_cases m <;> simp <;> ring

lemma PdevR_eq (m : Fin 3) (d w : Fin 3 → ℝ) (hdm : d m = 0) (hwm : w m = 0) (i : Fin 3) :
    PdevR m d w i = PR d w i - indR m i := by
  unfold PdevR indR
  split_ifs with h
  · subst h
    unfold PR BR ZR
    rw [sum3_ref (fun l => Real.exp (d l) * (1 / Real.exp (w l))) i,
      sum3_ref (fun l => Real.exp (d l)) i]
    simp only [hdm, hwm, Real.exp_zero]
    have hZ : 0 < 1 + Real.exp (d (oAi i)) + Real.exp (d (oBi i)) := by positivity
    field_simp
    ring
  · ring

def DevR (m : Fin 3) (d w : Fin 3 → ℝ) (i : Fin 3) : ℝ :=
  cR i.castSucc / rR i * Gm1R d w i + hR / rR i * PdevR m d w i +
    (cR (oAi i).castSucc / rR i * (ER d w i (oAi i) * GR d w (oAi i)) +
      cR (oBi i).castSucc / rR i * (ER d w i (oBi i) * GR d w (oBi i)))

lemma cR_cast (i : Fin 3) : cR i.castSucc = rR i - hR * bR i := by fin_cases i <;> rfl

lemma cR_div (i : Fin 3) : cR i.castSucc / rR i = 1 - hR * bR i / rR i := by
  have := (rR_pos i).ne'
  rw [cR_cast]; field_simp

lemma DevR_eq (m : Fin 3) (d w : Fin 3 → ℝ) (hdm : d m = 0) (hwm : w m = 0) (i : Fin 3) :
    DevR m d w i = PhiR d w i - (1 - platArgR m i) := by
  unfold DevR PhiR platArgR
  rw [Gm1R_eq, PdevR_eq m d w hdm hwm, cR_div]
  have := (rR_pos i).ne'
  field_simp
  ring

section
variable {z : E4} {d w : Fin 3 → Dl} {df wf : Fin 3 → E4 → ℝ}
variable (m : Fin 3) (hd : ∀ l, DMem (d l) (df l) z) (hw : ∀ l, DMem (w l) (wf l) z)
  (hdm : df m = fun _ => 0) (hwm : wf m = fun _ => 0)
include hd hw

omit hd hw in
lemma dmem_two : DMem (Dl.const two) (fun _ => (2 : ℝ)) z := by
  apply dmem_const; unfold Mem two; push_cast; unfold Ur; constructor <;> linarith

lemma dmem_Gm1 (j : Fin 3) :
    DMem (Dl.Gm1 d w j) (fun x => Gm1R (fun l => df l x) (fun l => wf l x) j) z := by
  have h1 := dmem_eta hd j
  have h2 := dmem_eta (fun l => dmem_sub (hd l) (hw l)) j
  have h2' : DMem (Dl.smul two (Dl.eta d j)) (fun x => 2 * etaR (fun l => df l x) j) z :=
    dmem_smul (by unfold Mem two; push_cast; unfold Ur; constructor <;> linarith) h1
  exact dmem_div (dmem_sub (dmem_sub h2 h2') (dmem_mul h1 h1))
    (dmem_mul (dmem_add dmem_one' h1) (dmem_add dmem_one' h1))

include hdm hwm in
lemma dmem_Pdev (i : Fin 3) :
    DMem (Dl.Pdev m d w i) (fun x => PdevR m (fun l => df l x) (fun l => wf l x) i) z := by
  unfold Dl.Pdev PdevR
  by_cases h : i = m
  · simp only [h, if_true]
    have two' : Mem two 2 := by unfold Mem two; push_cast; unfold Ur; constructor <;> linarith
    have ea := dmem_ex1 m hd hdm (oAi m)
    have eb := dmem_ex1 m hd hdm (oBi m)
    have wa := dmem_ewn1 m hw hwm (oAi m)
    have wb := dmem_ewn1 m hw hwm (oBi m)
    have hZ := dmem_Z m hd hw hdm hwm
    exact dmem_div (dmem_sub (dmem_sub (dmem_add (dmem_mul ea wa) (dmem_mul eb wb))
      (dmem_smul two' (dmem_add ea eb))) (dmem_mul (dmem_add ea eb) (dmem_add ea eb))) (dmem_mul hZ hZ)
  · simp only [h, if_false]
    exact dmem_P m hd hw hdm hwm i

include hdm hwm in
lemma dmem_Dev (i : Fin 3) :
    DMem (Dl.Dev m d w i) (fun x => DevR m (fun l => df l x) (fun l => wf l x) i) z :=
  dmem_add (dmem_add (dmem_smul (mem_cr i i) (dmem_Gm1 hd hw i))
    (dmem_smul (mem_hr i) (dmem_Pdev m hd hw hdm hwm i))) (dmem_leakTerms hd hw i)

include hdm hwm in
lemma dmem_delta (i : Fin 3) :
    DMem (Dl.delta m d w i)
      (fun x => -Real.log (1 - -(DevR m (fun l => df l x) (fun l => wf l x) i / (1 - platArgR m i)))) z :=
  dmem_neglog (dmem_neg (dmem_div (dmem_Dev m hd hw hdm hwm i)
    (dmem_const (mem_platPhi m i) z)))
end

/-- The dependency-free plateau error equals the true one. -/
lemma delta_form (σ : E4) (m i : Fin 3) :
    -Real.log (1 - -(DevR m (fun l => xOf σ l - xOf σ m) (fun l => vOf σ l - vOf σ m) i /
        (1 - platArgR m i))) = AccS σ m i - AccPlat m i := by
  have hp : 0 < 1 - platArgR m i := by
    have := mem_platPhi m i; exact pos_of_mem this (platPhi_pos m i)
  have hP := PhiS_pos σ m i
  rw [DevR_eq m _ _ (by simp) (by simp)]
  unfold AccS AccPlat
  have e1 : 1 - -((PhiR (fun l => xOf σ l - xOf σ m) (fun l => vOf σ l - vOf σ m) i -
      (1 - platArgR m i)) / (1 - platArgR m i)) = PhiS σ m i / (1 - platArgR m i) := by
    unfold PhiS; field_simp; ring
  rw [e1, Real.log_div hP.ne' hp.ne']
  simp only [sub_sub_cancel]; ring

/-- Guard region for winner `m`: losers trail by `[GAP, SPR]`, relative speeds within `W`. -/
def InG (m : Fin 3) (σ : E4) : Prop :=
  ∀ l, l ≠ m → (-(SPRc : ℝ) ≤ xOf σ l - xOf σ m ∧ xOf σ l - xOf σ m ≤ -(GAPc : ℝ)) ∧
    (-(Wc : ℝ) ≤ vOf σ l - vOf σ m ∧ vOf σ l - vOf σ m ≤ (Wc : ℝ))

lemma mem_abs_le {a : Iv} {x : ℝ} (hx : Mem a x) : |x| * Ur ≤ (magn a : ℝ) := by
  have hU := Ur_pos
  have habs : ∀ t : ℤ, ((iabs t : ℤ) : ℝ) = |(t : ℝ)| := by
    intro t; unfold iabs; split_ifs with h
    · push_cast; rw [abs_of_neg (by exact_mod_cast h)]
    · push_cast; rw [abs_of_nonneg (by exact_mod_cast (not_lt.1 h))]
  unfold magn
  push_cast
  rw [habs, habs]
  have e : |x| * Ur = |x * Ur| := by rw [abs_mul, abs_of_pos hU]
  rw [e]
  apply abs_le.2
  have h1 := hx.1; have h2 := hx.2
  have := neg_abs_le (a.lo : ℝ); have := le_abs_self (a.hi : ℝ)
  have := le_max_left |(a.lo : ℝ)| |(a.hi : ℝ)|; have := le_max_right |(a.lo : ℝ)| |(a.hi : ℝ)|
  constructor <;> linarith

lemma tanMax_ge (a : Dl) (h : Fin 4) : magn (a.tan h) ≤ tanMax a := by
  unfold tanMax; fin_cases h <;> simp [Dl.tan]

def projE (i : Fin 4) : E4 →L[ℝ] ℝ := ContinuousLinearMap.proj (R := ℝ) (φ := fun _ : Fin 4 => ℝ) i
def xL (l : Fin 3) : E4 →L[ℝ] ℝ := match l with | 0 => projE 0 | 1 => projE 1 | 2 => 0
def vL (l : Fin 3) : E4 →L[ℝ] ℝ := match l with | 0 => projE 2 | 1 => projE 3 | 2 => 0

lemma hasFDerivAt_xOf (l : Fin 3) (σ : E4) : HasFDerivAt (fun τ : E4 => xOf τ l) (xL l) σ := by
  fin_cases l
  · exact hasFDerivAt_apply 0 σ
  · exact hasFDerivAt_apply 1 σ
  · exact hasFDerivAt_const 0 σ

lemma hasFDerivAt_vOf (l : Fin 3) (σ : E4) : HasFDerivAt (fun τ : E4 => vOf τ l) (vL l) σ := by
  fin_cases l
  · exact hasFDerivAt_apply 2 σ
  · exact hasFDerivAt_apply 3 σ
  · exact hasFDerivAt_const 0 σ

lemma mem_int (k : ℤ) : Mem ⟨k * U, k * U⟩ (k : ℝ) := by
  unfold Mem; push_cast; unfold Ur; constructor <;> ring_nf <;> rfl

lemma dmem_regVar (m l : Fin 3) (hlm : l ≠ m) (vel : Bool) {lo hi : ℤ} {σ : E4}
    (hval : Mem ⟨lo, hi⟩ (if vel then vOf σ l - vOf σ m else xOf σ l - xOf σ m)) :
    DMem (Dl.regVar m l lo hi vel)
      (fun τ => if vel then vOf τ l - vOf τ m else xOf τ l - xOf τ m) σ := by
  intro _
  cases vel
  · refine ⟨by simpa [Dl.regVar] using hval, _, (hasFDerivAt_xOf l σ).sub (hasFDerivAt_xOf m σ),
      fun h => ?_⟩
    fin_cases l <;> fin_cases m <;> simp at hlm <;> fin_cases h <;>
      simp [Dl.regVar, Dl.tan, ind, xL, vL, projE, Iv.sub, Iv.one, Iv.zero] <;>
      first | exact mem_int 0 | exact mem_int 1 | exact mem_int (-1) |
        (have := mem_int 1; simpa using this) | (have := mem_int (-1); simpa using this) |
        (have := mem_int 0; simpa using this)
  · refine ⟨by simpa [Dl.regVar] using hval, _, (hasFDerivAt_vOf l σ).sub (hasFDerivAt_vOf m σ),
      fun h => ?_⟩
    fin_cases l <;> fin_cases m <;> simp at hlm <;> fin_cases h <;>
      simp [Dl.regVar, Dl.tan, ind, xL, vL, projE, Iv.sub, Iv.one, Iv.zero] <;>
      first | exact mem_int 0 | exact mem_int 1 | exact mem_int (-1) |
        (have := mem_int 1; simpa using this) | (have := mem_int (-1); simpa using this) |
        (have := mem_int 0; simpa using this)

theorem region_sound (m : Fin 3) (hok : (regionBound m).1 = true) {σ : E4} (hσ : InG m σ)
    (k : Fin 3) (hk : k ≠ 2) :
    |deltaS σ m k| * Ur ≤ ((regionBound m).2.1 : ℝ) ∧
      ∃ δ' : E4 →L[ℝ] ℝ, HasFDerivAt (fun τ => deltaS τ m k) δ' σ ∧
        ∀ h, |δ' (Pi.single h 1)| * Ur ≤ ((regionBound m).2.2 : ℝ) := by
  set d : Fin 3 → Dl := fun l => if l = m then Dl.const Iv.zero else
    Dl.regVar m l (-SPRc * U) (-GAPc * U) false
  set w : Fin 3 → Dl := fun l => if l = m then Dl.const Iv.zero else
    Dl.regVar m l (-Wc * U) (Wc * U) true
  set df : Fin 3 → E4 → ℝ := fun l τ => xOf τ l - xOf τ m
  set wf : Fin 3 → E4 → ℝ := fun l τ => vOf τ l - vOf τ m
  have hd : ∀ l, DMem (d l) (df l) σ := by
    intro l; by_cases h : l = m
    · subst h; simp only [d, df, if_true, sub_self]; exact dmem_const mem_zero σ
    · simp only [d, h, if_false]
      have hb := (hσ l h).1
      have hval : Mem ⟨-SPRc * U, -GAPc * U⟩ (xOf σ l - xOf σ m) := by
        have hU : ((U : ℤ) : ℝ) = Ur := rfl
        constructor
        · push_cast; rw [hU]; have := mul_le_mul_of_nonneg_right hb.1 Ur_pos.le; linarith
        · push_cast; rw [hU]; have := mul_le_mul_of_nonneg_right hb.2 Ur_pos.le; linarith
      have := dmem_regVar m l h false (by simpa using hval)
      simpa using this
  have hw : ∀ l, DMem (w l) (wf l) σ := by
    intro l; by_cases h : l = m
    · subst h; simp only [w, wf, if_true, sub_self]; exact dmem_const mem_zero σ
    · simp only [w, h, if_false]
      have hb := (hσ l h).2
      have hval : Mem ⟨-Wc * U, Wc * U⟩ (vOf σ l - vOf σ m) := by
        have hU : ((U : ℤ) : ℝ) = Ur := rfl
        constructor
        · push_cast; rw [hU]; have := mul_le_mul_of_nonneg_right hb.1 Ur_pos.le; linarith
        · push_cast; rw [hU]; have := mul_le_mul_of_nonneg_right hb.2 Ur_pos.le; linarith
      have := dmem_regVar m l h true (by simpa using hval)
      simpa using this
  have hdm : df m = fun _ => 0 := by funext τ; simp [df]
  have hwm : wf m = fun _ => 0 := by funext τ; simp [wf]
  have hdel : ∀ i, DMem (Dl.delta m d w i) (fun τ => AccS τ m i - AccPlat m i) σ := by
    intro i
    have := dmem_delta m hd hw hdm hwm i
    have e : (fun x => -Real.log (1 - -(DevR m (fun l => df l x) (fun l => wf l x) i / (1 - platArgR m i)))) =
        fun τ => AccS τ m i - AccPlat m i := by
      funext τ; exact delta_form τ m i
    rwa [e] at this
  have hr : DMem (Dl.sub (Dl.delta m d w k) (Dl.delta m d w 2)) (fun τ => deltaS τ m k) σ :=
    dmem_sub (hdel k) (hdel 2)
  have hrd : regionDuals m = (Dl.sub (Dl.delta m d w 0) (Dl.delta m d w 2),
      Dl.sub (Dl.delta m d w 1) (Dl.delta m d w 2)) := rfl
  unfold regionBound at hok ⊢
  rw [hrd] at hok ⊢
  simp only [Bool.and_eq_true, Bool.not_eq_true'] at hok
  obtain ⟨⟨hb1, hb2⟩, -⟩ := hok
  fin_cases k
  · obtain ⟨hv, δ', hδ, ht⟩ := hr hb1
    refine ⟨(mem_abs_le hv).trans (by exact_mod_cast le_max_left _ _), δ', hδ, fun h => ?_⟩
    exact (mem_abs_le (ht h)).trans (by exact_mod_cast (tanMax_ge _ h).trans (le_max_left _ _))
  · obtain ⟨hv, δ', hδ, ht⟩ := hr hb2
    refine ⟨(mem_abs_le hv).trans (by exact_mod_cast le_max_right _ _), δ', hδ, fun h => ?_⟩
    exact (mem_abs_le (ht h)).trans (by exact_mod_cast (tanMax_ge _ h).trans (le_max_right _ _))
  · exact absurd rfl hk

end
end BDRS.A34
