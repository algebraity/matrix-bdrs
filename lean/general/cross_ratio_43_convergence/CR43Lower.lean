import CR43Cell

/-!
# Soundness of `scalarLower`
-/

namespace BDRS.CR43.Checker
open BDRS.CR43
noncomputable section

lemma rRem_nonneg (ρ A B : ℝ) : 0 ≤ rRem ρ A B :=
  mul_nonneg (sq_nonneg _) (E2_nonneg _)

lemma rDen_pos (ρ A B : ℝ) : 0 < rDen ρ A B := by
  unfold rDen
  have h1 := Uf_nonneg (ρ * A); have h2 := Uf_nonneg (ρ * B)
  have : 0 < om := by unfold om; norm_num
  have : 0 < 1 - om := by unfold om; norm_num
  have : 0 < pad := by unfold pad; norm_num
  positivity

lemma rDshift_nonneg (ρ A B : ℝ) : 0 ≤ rDshift ρ A B := by
  unfold rDshift rPw
  have : 0 < om := by unfold om; norm_num
  have : 0 < 1 - om := by unfold om; norm_num
  have : 0 < xi := by unfold xi; norm_num
  have := rDen_pos ρ A B
  positivity

lemma mem_self_hi {I : Iv} {x : ℝ} (hx : Mem I x) : Mem I ((I.hi : ℝ) / Ur) := by
  have hU := Ur_pos
  unfold Mem; rw [div_mul_cancel₀ _ hU.ne']
  exact ⟨hx.1.trans hx.2, le_rfl⟩

lemma mem_between {I : Iv} {x y z : ℝ} (hx : Mem I x) (hz : Mem I z) (hxy : x ≤ y) (hyz : y ≤ z) :
    Mem I y := by
  have hU := Ur_pos
  exact ⟨hx.1.trans (mul_le_mul_of_nonneg_right hxy hU.le),
    (mul_le_mul_of_nonneg_right hyz hU.le).trans hz.2⟩

/-- Soundness of the cell lower bound. -/
theorem scalarLower_sound {radius a b fr : Iv} {ρ A B f : ℝ} (hρ : Mem radius ρ) (hA : Mem a A)
    (hB : Mem b B) (hf : Mem fr f) (hfr0 : 0 ≤ fr.lo) (hfr1 : fr.hi ≤ U) (hVa : Vf (ρ * A) ≤ 2)
    (h : 0 ≤ scalarLower radius a b fr) : 0 ≤ gT ρ A B (Tf ρ A B f) := by
  have hU := Ur_pos
  dsimp only [scalarLower] at h
  set p := pre radius a b with hp
  set Va := Vf (ρ * A)
  set Vb := Vf (ρ * B)
  have hVa0 : 0 ≤ Va := Vf_nonneg _
  have hVb0 : 0 ≤ Vb := Vf_nonneg _
  set t := blend (sub ZERO p.va) p.vb fr with ht
  cases hc1 : (p.ok && serOK t) with
  | false => simp [hc1] at h
  | true =>
  simp only [hc1, Bool.not_true, Bool.false_eq_true, ↓reduceIte] at h
  simp only [Bool.and_eq_true] at hc1
  obtain ⟨hok, hst⟩ := hc1
  obtain ⟨hva, hvb, hfi, hre, hdi, hds⟩ := mem_pre hρ hA hB hok
  have hlow : Mem (sub ZERO p.va) (-Va) := by simpa using mem_sub mem_ZERO hva
  have hle : -Va ≤ Vb := by linarith
  have hT : Mem t (Tf ρ A B f) := mem_blend hlow hvb hle hf
  have hgT := evalAt_le hfi hre hdi hds hT hst
  by_cases hd : 0 ≤ evalAt p t
  · rw [if_pos hd] at h
    have : (0:ℝ) ≤ evalAt p t := by exact_mod_cast hd
    have := this.trans hgT
    exact nonneg_of_mul_nonneg_left this hU
  rw [if_neg hd] at h
  set tl := blend (sub ZERO p.va) p.vb (point fr.lo)
  set tr := blend (sub ZERO p.va) p.vb (point fr.hi)
  cases hc2 : (serOK tl && serOK tr) with
  | false => simp [hc2] at h
  | true =>
  simp only [hc2, Bool.not_true, Bool.false_eq_true, ↓reduceIte] at h
  simp only [Bool.and_eq_true] at hc2
  obtain ⟨hsl, hsr⟩ := hc2
  set expT := series0 t
  set nnd := imax ZERO (sub ZERO p.diff)
  set Y := mul expT (add TWO t)
  set X := add (divInt (imax ONE expT) 3) (mul SHIFT expT)
  set curv := add (mul nnd X) (mul p.dshift Y)
  set span := mul (point (fr.hi - fr.lo)) (add p.va p.vb)
  set corr := (divInt (mul curv (sq span)) 8).hi
  have hmax : 0 ≤ min (evalAt p tl) (evalAt p tr) - corr := by
    rcases le_max_iff.1 h with h' | h'
    · exact absurd h' hd
    · exact h'
  -- Endpoints of the fraction.
  set f0 : ℝ := (fr.lo : ℝ) / Ur
  set f1 : ℝ := (fr.hi : ℝ) / Ur
  have hf0 : f0 ≤ f := mem_lo_le hf
  have hf1 : f ≤ f1 := mem_le_hi hf
  have hf00 : 0 ≤ f0 := div_nonneg (by exact_mod_cast hfr0) hU.le
  have hf11 : f1 ≤ 1 := by
    rw [div_le_one hU, ← U_cast]; exact_mod_cast hfr1
  have hfr0m : Mem fr f0 := by
    unfold Mem; simp only [f0, div_mul_cancel₀ _ hU.ne']
    exact ⟨le_rfl, hf.1.trans hf.2⟩
  have hfr1m : Mem fr f1 := by
    unfold Mem; simp only [f1, div_mul_cancel₀ _ hU.ne']
    exact ⟨hf.1.trans hf.2, le_rfl⟩
  set T := Tf ρ A B f
  set T0 := Tf ρ A B f0
  set T1 := Tf ρ A B f1
  have hTf : ∀ g, Tf ρ A B g = -Va + g * (Va + Vb) := by intro g; unfold Tf; ring
  have eT : T = -Va + f * (Va + Vb) := hTf f
  have eT0 : T0 = -Va + f0 * (Va + Vb) := hTf f0
  have eT1 : T1 = -Va + f1 * (Va + Vb) := hTf f1
  have hT0T : T0 ≤ T := by rw [eT, eT0]; nlinarith
  have hTT1 : T ≤ T1 := by rw [eT, eT1]; nlinarith
  have hT0t : Mem t T0 := mem_blend hlow hvb hle hfr0m
  have hT1t : Mem t T1 := mem_blend hlow hvb hle hfr1m
  have htl : Mem tl T0 := mem_blend hlow hvb hle (mem_point fr.lo)
  have htr : Mem tr T1 := mem_blend hlow hvb hle (mem_point fr.hi)
  have hleft := evalAt_le hfi hre hdi hds htl hsl
  have hright := evalAt_le hfi hre hdi hds htr hsr
  -- Curvature bound for the elementary piece.
  set M3 : ℝ := (Y.hi : ℝ) / Ur
  have hYmem : ∀ τ, T0 ≤ τ → τ ≤ T1 → Mem Y (Real.exp τ * (2 + τ)) := by
    intro τ h0 h1
    have hτ := mem_between hT0t hT1t h0 h1
    exact mem_mul (mem_series0 hτ hst) (mem_add mem_TWO hτ)
  have hM3 : ∀ τ, T0 ≤ τ → τ ≤ T1 → Real.exp τ * (2 + τ) ≤ M3 :=
    fun τ h0 h1 => mem_le_hi (hYmem τ h0 h1)
  have fb := fallback_real (first := rFirst ρ A B) (rem := rRem ρ A B) (diff := rDiff ρ A B)
    (dshift := rDshift ρ A B) (rRem_nonneg ρ A B) (rDshift_nonneg ρ A B) hM3 hT0T hTT1
  dsimp only at fb
  have hg : ∀ τ, gT ρ A B τ = rFirst ρ A B - Real.exp τ * rRem ρ A B -
      rDiff ρ A B * (E1 τ * (1 + xi * τ)) + rDshift ρ A B * (τ ^ 2 * E1 τ) := fun τ => rfl
  rw [← hg, ← hg, ← hg] at fb
  set Mb := max 0 (-rDiff ρ A B) * (max 1 (Real.exp T1) / 3 + xi * Real.exp T1) + rDshift ρ A B * M3
  -- Interval facts about the curvature and the correction.
  have hX : Mem X (max 1 (Real.exp T1) / 3 + xi * Real.exp T1) := by
    have h3 := mem_divInt (mem_imax mem_ONE (mem_series0 hT1t hst)) (show (0:ℤ) < 3 by norm_num)
    push_cast at h3
    exact mem_add h3 (mem_mul mem_SHIFT (mem_series0 hT1t hst))
  have hN : Mem nnd (max 0 (-rDiff ρ A B)) := by simpa using mem_imax mem_ZERO (mem_sub mem_ZERO hdi)
  have hYhi : Mem Y M3 := mem_self_hi (hYmem T1 (hT0T.trans hTT1) le_rfl)
  have hcurv : Mem curv Mb := mem_add (mem_mul hN hX) (mem_mul hds hYhi)
  set Mstar : ℝ := (curv.hi : ℝ) / Ur
  have hMb : Mb ≤ Mstar := mem_le_hi hcurv
  have hcm : Mem curv Mstar := mem_self_hi hcurv
  set S := T1 - T0
  have hS0 : 0 ≤ S := by simp only [S]; linarith
  have hspan : Mem span S := by
    have := mem_mul (mem_point (fr.hi - fr.lo)) (mem_add hva hvb)
    have e : ((fr.hi - fr.lo : ℤ) : ℝ) / Ur * (Va + Vb) = S := by
      simp only [S]; rw [eT0, eT1]; push_cast; simp only [f0, f1]; ring
    rwa [e] at this
  have hcorr : Mem (divInt (mul curv (sq span)) 8) (Mstar * S ^ 2 / 8) := by
    have := mem_divInt (mem_mul hcm (mem_sq hspan)) (show (0:ℤ) < 8 by norm_num)
    push_cast at this; exact this
  have hcorrhi : Mstar * S ^ 2 / 8 * Ur ≤ corr := hcorr.2
  -- The curvature is nonnegative.
  have hT1m2 : -2 ≤ T1 := by
    rw [eT1]; nlinarith [hf00.trans (hf0.trans hf1)]
  have hMb0 : 0 ≤ Mb := by
    have h1 : 0 ≤ max 0 (-rDiff ρ A B) := le_max_left _ _
    have h2 : 0 ≤ max 1 (Real.exp T1) / 3 + xi * Real.exp T1 := by
      have : 0 < xi := by unfold xi; norm_num
      have := Real.exp_pos T1
      have : 0 ≤ max 1 (Real.exp T1) := le_trans zero_le_one (le_max_left _ _)
      positivity
    have h3 : 0 ≤ M3 := le_trans (mul_nonneg (Real.exp_pos T1).le (by linarith))
      (hM3 T1 (hT0T.trans hTT1) le_rfl)
    have := rDshift_nonneg ρ A B
    positivity
  -- Combine.
  set g0 := gT ρ A B T0
  set g1 := gT ρ A B T1
  set gm := gT ρ A B T
  set m := min g0 g1
  have hSd : S = T1 - T0 := rfl
  have hm1 : S * m ≤ (T1 - T) * g0 + (T - T0) * g1 := by
    have h1 := mul_le_mul_of_nonneg_left (min_le_left g0 g1) (show 0 ≤ T1 - T by linarith only [hTT1])
    have h2 := mul_le_mul_of_nonneg_left (min_le_right g0 g1) (show 0 ≤ T - T0 by linarith only [hT0T])
    rw [hSd]; linarith only [h1, h2]
  have hQ : (T - T0) * (T1 - T) ≤ S ^ 2 / 4 := by
    rw [hSd]; nlinarith only [sq_nonneg (2 * T - T0 - T1)]
  have hP : (T - T0) * (T1 - T) * S ≤ S ^ 3 / 4 := by
    have := mul_le_mul_of_nonneg_right hQ hS0
    have e : S ^ 2 / 4 * S = S ^ 3 / 4 := by ring
    linarith only [this, e]
  have hkey : m - Mstar * S ^ 2 / 8 ≤ gm := by
    rcases eq_or_lt_of_le hS0 with hS | hS
    · have hT1 : T1 = T0 := by linarith only [hS, hSd]
      have hTe : T = T0 := le_antisymm (hTT1.trans hT1.le) hT0T
      have hg : gm = g0 := by simp only [gm, g0, hTe]
      rw [← hS, hg]
      have := min_le_left g0 g1
      linarith only [this]
    · have hPb := mul_le_mul_of_nonneg_left hP hMb0
      have h1 : S * m - Mb * (S ^ 3 / 4) / 2 ≤ S * gm := by
        linarith only [fb, hm1, hPb]
      have h2 : Mb * (S ^ 3 / 4) / 2 ≤ Mstar * S ^ 3 / 8 := by
        have := mul_le_mul_of_nonneg_right hMb (show 0 ≤ S ^ 3 by positivity)
        linarith only [this]
      have e : S * (m - Mstar * S ^ 2 / 8) = S * m - Mstar * S ^ 3 / 8 := by ring
      have h3 : S * (m - Mstar * S ^ 2 / 8) ≤ S * gm := by linarith only [h1, h2, e]
      exact le_of_mul_le_mul_left h3 hS
  have hmaxR : (0:ℝ) ≤ min ((evalAt p tl : ℤ) : ℝ) (evalAt p tr) - corr := by exact_mod_cast hmax
  have hmin : min ((evalAt p tl : ℤ) : ℝ) (evalAt p tr) ≤ m * Ur := by
    rw [min_mul_of_nonneg _ _ hU.le]
    exact min_le_min hleft hright
  have h5 : (m - Mstar * S ^ 2 / 8) * Ur ≤ gm * Ur := mul_le_mul_of_nonneg_right hkey hU.le
  have h6 : (m - Mstar * S ^ 2 / 8) * Ur = m * Ur - Mstar * S ^ 2 / 8 * Ur := by ring
  have : 0 ≤ gm * Ur := by linarith only [h5, h6, hmaxR, hmin, hcorrhi]
  exact nonneg_of_mul_nonneg_left this hU

end
end BDRS.CR43.Checker
