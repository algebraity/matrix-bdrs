import A34BulkSound
import A34Sched

/-! # Enclosures along the exact orbit -/

namespace BDRS.A34
noncomputable section
open Iv
attribute [local irreducible] U

/-- Chart: positions `λ u`, increments `h w`. -/
def chartR (u : E4) : E4 := ![lamR * u 0, lamR * u 1, hR * u 2, hR * u 3]
/-- Orbit of the exact reduced BDRS map from the chart point. -/
def orb (n : ℕ) (u : E4) : E4 := stepR^[n] (chartR u)

lemma orb_succ (n : ℕ) (u : E4) : orb (n + 1) u = stepR (orb n u) := by
  unfold orb; rw [Function.iterate_succ_apply']

/-- The box of radius `R/U` around the center `c/U`. -/
def Box (c : Fin 4 → ℤ) (R : ℤ) : Set E4 := {u | ∀ h, |u h - (c h : ℝ) / Ur| * Ur ≤ R}

def EncAt (c : Fin 4 → ℤ) (R : ℤ) (n : ℕ) (e : Enc) : Prop :=
  ∀ u ∈ Box c R, EncMem e (fun k x => orb n x k) u

theorem encAt_item {c R n e} (h : EncAt c R n e) (i : Item) :
    EncAt c R (n + itemLen i) (runItem e i) := by
  intro u hu
  cases i with
  | loc m =>
    have := stepEnc_sound m (h u hu)
    simpa [runItem, itemLen, orb_succ] using this
  | blk m N =>
    have := bulkEnc_sound m N (fun j x => orb (n + j) x) (fun j x => by rw [← orb_succ]; rfl) (h u hu)
    simpa [runItem, itemLen] using this

theorem encAt_sched {c R} : ∀ (l : List Item) {n e}, EncAt c R n e → EncAt c R (n + schedLen l) (runSched e l)
  | [], n, e, h => by simpa [runSched, schedLen] using h
  | i :: is, n, e, h => by
    have := encAt_sched is (encAt_item h i)
    simpa [runSched, schedLen, Nat.add_assoc] using this

/-- A chunk certificate: the stored enclosure is what the computation returns. -/
theorem encAt_chunk {c R n e e'} (h : EncAt c R n e) (l : List Item) (heq : runSched e l = e')
    {n' : ℕ} (hn : n + schedLen l = n') : EncAt c R n' e' := by
  subst heq hn; exact encAt_sched l h

lemma dmem_coord {c R : ℤ} {u : E4} (h : Fin 4) (hu : |u h - (c : ℝ) / Ur| * Ur ≤ R) :
    DMem (zdual h c R) (fun x => x h) u := by
  intro _
  have hU := Ur_pos
  have hb := abs_le.1 (show |u h * Ur - c| ≤ (R : ℝ) by
    rw [show u h * Ur - c = (u h - c / Ur) * Ur by field_simp, abs_mul, abs_of_pos hU]; exact hu)
  refine ⟨⟨?_, ?_⟩, ContinuousLinearMap.proj (R := ℝ) (φ := fun _ : Fin 4 => ℝ) h,
    hasFDerivAt_apply h u, fun k => ?_⟩
  · simp [zdual]; linarith
  · simp [zdual]; linarith
  · fin_cases h <;> fin_cases k <;> simp [zdual, zdual.Dl.ind', Dl.tan, Pi.single_apply] <;>
      first | exact mem_one | exact mem_zero

theorem encAt_chart (c : Fin 4 → ℤ) (R : ℤ) : EncAt c R 0 (chartEnc c R) := by
  intro u hu k
  have hz := fun h => dmem_coord (c := c h) (R := R) h (hu h)
  fin_cases k
  · simpa [chartEnc, orb, chartR, Enc.get] using dmem_smul mem_lam (hz 0)
  · simpa [chartEnc, orb, chartR, Enc.get] using dmem_smul mem_lam (hz 1)
  · simpa [chartEnc, orb, chartR, Enc.get] using dmem_smul mem_h (hz 2)
  · simpa [chartEnc, orb, chartR, Enc.get] using dmem_smul mem_h (hz 3)

/-- Back to chart coordinates. -/
def unchartR (σ : E4) : E4 := ![σ 0 / lamR, σ 1 / lamR, σ 2 / hR, σ 3 / hR]

theorem unchart_mem {c R n e} (h : EncAt c R n e) {u : E4} (hu : u ∈ Box c R) :
    EncMem (unchartEnc e) (fun k x => unchartR (orb n x) k) u := by
  have he := h u hu
  have hl : DMem (Dl.const lamIv) (fun _ => lamR) u := dmem_const mem_lam u
  have hh : DMem (Dl.const hIv) (fun _ => hR) u := dmem_const mem_h u
  intro k
  fin_cases k
  · simpa [unchartEnc, unchartR, Enc.get] using dmem_div (he 0) hl
  · simpa [unchartEnc, unchartR, Enc.get] using dmem_div (he 1) hl
  · simpa [unchartEnc, unchartR, Enc.get] using dmem_div (he 2) hh
  · simpa [unchartEnc, unchartR, Enc.get] using dmem_div (he 3) hh

end
end BDRS.A34
