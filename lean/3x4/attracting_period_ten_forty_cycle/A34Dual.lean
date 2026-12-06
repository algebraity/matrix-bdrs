import A34Exp

/-! # Soundness of the dual (value + four partial derivatives) arithmetic -/

namespace BDRS.A34
noncomputable section
open Iv
attribute [local irreducible] U

abbrev E4 := Fin 4 → ℝ

/-- `d` encloses the value of `f` at `z` and its four partial derivatives, unless flagged. -/
def DMem (d : Dl) (f : E4 → ℝ) (z : E4) : Prop :=
  d.bad = false → Mem d.v (f z) ∧
    ∃ f' : E4 →L[ℝ] ℝ, HasFDerivAt f f' z ∧ ∀ h, Mem (d.tan h) (f' (Pi.single h 1))

lemma map2_tan (bad : Bool) (v : Iv) (f : Iv → Iv → Iv) (a b : Dl) (h : Fin 4) :
    (Dl.map2 bad v f a b).tan h = f (a.tan h) (b.tan h) := by
  fin_cases h <;> rfl

lemma tan_neg (a : Dl) (h : Fin 4) : (Dl.neg a).tan h = Iv.neg (a.tan h) := by fin_cases h <;> rfl
lemma tan_smul (c : Iv) (a : Dl) (h : Fin 4) : (Dl.smul c a).tan h = Iv.mul c (a.tan h) := by
  fin_cases h <;> rfl
lemma tan_exp (a : Dl) (h : Fin 4) : (Dl.exp a).tan h = Iv.mul (expIv a.v) (a.tan h) := by
  fin_cases h <;> rfl
lemma tan_neglog (a : Dl) (h : Fin 4) :
    (Dl.neglog a).tan h = Iv.dvi (a.tan h) (Iv.sub one a.v) := by fin_cases h <;> rfl

lemma dmem_const {a : Iv} {c : ℝ} (hc : Mem a c) (z : E4) : DMem (Dl.const a) (fun _ => c) z := by
  intro _
  refine ⟨hc, 0, hasFDerivAt_const c z, fun h => ?_⟩
  fin_cases h <;> exact mem_zero

lemma dmem_add {a b : Dl} {f g : E4 → ℝ} {z : E4} (ha : DMem a f z) (hb : DMem b g z) :
    DMem (Dl.add a b) (fun x => f x + g x) z := by
  intro hbad
  simp only [Dl.add, Dl.map2, Bool.or_eq_false_iff] at hbad
  obtain ⟨hv, f', hf, ht⟩ := ha hbad.1
  obtain ⟨gv, g', hg, gt⟩ := hb hbad.2
  refine ⟨mem_add hv gv, f' + g', hf.add hg, fun h => ?_⟩
  rw [show (Dl.add a b).tan h = _ from map2_tan _ _ _ a b h]
  exact mem_add (ht h) (gt h)

lemma dmem_sub {a b : Dl} {f g : E4 → ℝ} {z : E4} (ha : DMem a f z) (hb : DMem b g z) :
    DMem (Dl.sub a b) (fun x => f x - g x) z := by
  intro hbad
  simp only [Dl.sub, Dl.map2, Bool.or_eq_false_iff] at hbad
  obtain ⟨hv, f', hf, ht⟩ := ha hbad.1
  obtain ⟨gv, g', hg, gt⟩ := hb hbad.2
  refine ⟨mem_sub hv gv, f' - g', hf.sub hg, fun h => ?_⟩
  rw [show (Dl.sub a b).tan h = _ from map2_tan _ _ _ a b h]
  exact mem_sub (ht h) (gt h)

lemma dmem_neg {a : Dl} {f : E4 → ℝ} {z : E4} (ha : DMem a f z) :
    DMem (Dl.neg a) (fun x => -f x) z := by
  intro hbad
  obtain ⟨hv, f', hf, ht⟩ := ha hbad
  refine ⟨mem_neg hv, -f', hf.neg, fun h => ?_⟩
  rw [tan_neg]; exact mem_neg (ht h)

lemma dmem_mul {a b : Dl} {f g : E4 → ℝ} {z : E4} (ha : DMem a f z) (hb : DMem b g z) :
    DMem (Dl.mul a b) (fun x => f x * g x) z := by
  intro hbad
  simp only [Dl.mul, Dl.map2, Bool.or_eq_false_iff] at hbad
  obtain ⟨hv, f', hf, ht⟩ := ha hbad.1
  obtain ⟨gv, g', hg, gt⟩ := hb hbad.2
  refine ⟨mem_mul hv gv, _, hf.mul hg, fun h => ?_⟩
  rw [show (Dl.mul a b).tan h = _ from map2_tan _ _ _ a b h]
  simp only [ContinuousLinearMap.add_apply, ContinuousLinearMap.smul_apply, smul_eq_mul]
  have := mem_add (mem_mul hv (gt h)) (mem_mul (ht h) gv)
  convert this using 1; ring

lemma dmem_smul {c : Iv} {c0 : ℝ} (hc : Mem c c0) {a : Dl} {f : E4 → ℝ} {z : E4}
    (ha : DMem a f z) : DMem (Dl.smul c a) (fun x => c0 * f x) z := by
  intro hbad
  obtain ⟨hv, f', hf, ht⟩ := ha hbad
  refine ⟨mem_mul hc hv, c0 • f', hf.const_mul c0, fun h => ?_⟩
  simp only [ContinuousLinearMap.smul_apply, smul_eq_mul]
  rw [tan_smul]; exact mem_mul hc (ht h)

lemma dmem_div {a b : Dl} {f g : E4 → ℝ} {z : E4} (ha : DMem a f z) (hb : DMem b g z) :
    DMem (Dl.div a b) (fun x => f x / g x) z := by
  intro hbad
  simp only [Dl.div, Dl.map2, Bool.or_eq_false_iff, Bool.not_eq_false', decide_eq_true_eq] at hbad
  obtain ⟨⟨hab, hbb⟩, hpos⟩ := hbad
  obtain ⟨hv, f', hf, ht⟩ := ha hab
  obtain ⟨gv, g', hg, gt⟩ := hb hbb
  have hg0 : 0 < g z := by
    have h1 : (0 : ℝ) < b.v.lo := by exact_mod_cast hpos
    have := gv.1; nlinarith [Ur_pos]
  have hq := mem_dvi hv gv hpos
  have hd : HasFDerivAt (fun x => f x * (g x)⁻¹)
      (f z • ((ContinuousLinearMap.toSpanSingleton ℝ (-(g z ^ 2)⁻¹)).comp g') + (g z)⁻¹ • f') z :=
    hf.mul ((hasFDerivAt_inv (𝕜 := ℝ) hg0.ne').comp z hg)
  have hfun : (fun x => f x / g x) = (fun x => f x * (g x)⁻¹) := by funext x; rw [div_eq_mul_inv]
  have hvdef : (Dl.div a b).v = Iv.dvi a.v b.v := rfl
  rw [hfun, hvdef]
  refine ⟨by simpa [div_eq_mul_inv] using hq, _, hd, fun h => ?_⟩
  rw [show (Dl.div a b).tan h = _ from map2_tan _ _ _ a b h]
  have := mem_dvi (mem_sub (ht h) (mem_mul hq (gt h))) gv hpos
  convert this using 1
  simp only [ContinuousLinearMap.add_apply, ContinuousLinearMap.smul_apply, smul_eq_mul,
    ContinuousLinearMap.comp_apply, ContinuousLinearMap.toSpanSingleton_apply]
  field_simp
  ring

lemma dmem_exp {a : Dl} {f : E4 → ℝ} {z : E4} (ha : DMem a f z) :
    DMem (Dl.exp a) (fun x => Real.exp (f x)) z := by
  intro hbad
  simp only [Dl.exp, Bool.or_eq_false_iff, Bool.not_eq_false'] at hbad
  obtain ⟨hv, f', hf, ht⟩ := ha hbad.1
  have he := mem_expIv hv hbad.2
  refine ⟨he, _, hf.exp, fun h => ?_⟩
  simp only [ContinuousLinearMap.smul_apply, smul_eq_mul]
  rw [tan_exp]; exact mem_mul he (ht h)

lemma dmem_neglog {a : Dl} {f : E4 → ℝ} {z : E4} (ha : DMem a f z) :
    DMem (Dl.neglog a) (fun x => -Real.log (1 - f x)) z := by
  intro hbad
  simp only [Dl.neglog, Bool.or_eq_false_iff, Bool.not_eq_false', decide_eq_true_eq] at hbad
  obtain ⟨⟨hab, hok⟩, hpos⟩ := hbad
  obtain ⟨hv, f', hf, ht⟩ := ha hab
  have hden := mem_sub mem_one hv
  have h1 : 0 < 1 - f z := by
    have h0 : (0 : ℝ) < (Iv.sub one a.v).lo := by exact_mod_cast hpos
    have := hden.1; nlinarith [Ur_pos]
  have hd := (hf.const_sub (1 : ℝ)).log h1.ne'
  refine ⟨mem_neglogIv hv hok, _, hd.neg, fun h => ?_⟩
  simp only [ContinuousLinearMap.neg_apply, ContinuousLinearMap.smul_apply, smul_eq_mul]
  rw [tan_neglog]
  have := mem_dvi (ht h) hden hpos
  convert this using 1
  field_simp

end
end BDRS.A34
