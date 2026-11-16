import Mathlib.Tactic

namespace BDRS.FourCycleOrder
noncomputable section

/-- The finite order argument excludes every nonconstant positive four-cycle under its explicit hypotheses. -/
theorem four_cycle_min_constant {F : ℝ → ℝ → ℝ} {s a b c d : ℝ}
    (hs : 0 < s) (ha : 0 < a) (hb : 0 < b) (hc : 0 < c) (hd : 0 < d)
    (hprev : ∀ x u v, 0 < x → 0 < u → u ≤ v → F x v ≤ F x u)
    (hprod : ∀ x u v, 0 < x → 0 < u → u < v → u*F x u < v*F x v)
    (hfix : F s s = s)
    (hbelow : ∀ x, 0 < x → x < s → x < F x x ∧ F x x ≤ s)
    (habove : ∀ x, s < x → s ≤ F x x ∧ F x x < x)
    (hminb : a ≤ b) (hminc : a ≤ c) (hmind : a ≤ d)
    (hr0 : b = F a d) (hr1 : c = F b a) (hr2 : d = F c b) (hr3 : a = F d c) :
    a=b ∧ a=c ∧ a=d := by
  have hdiaglo : ∀ x, 0 < x → x ≤ s → x ≤ F x x ∧ F x x ≤ s := by
    intro x hx hxs
    rcases hxs.eq_or_lt with he | he
    · subst x
      rw [hfix]
      exact ⟨le_rfl,le_rfl⟩
    · exact ⟨(hbelow x hx he).1.le,(hbelow x hx he).2⟩
  have hdiaghi : ∀ x, s ≤ x → s ≤ F x x ∧ F x x ≤ x := by
    intro x hxs
    rcases hxs.eq_or_lt with he | he
    · rw [←he,hfix]
      exact ⟨le_rfl,le_rfl⟩
    · exact ⟨(habove x he).1,(habove x he).2.le⟩
  by_cases has : a=s
  · have hba : b=a := by
      have h := hprev a a d ha ha hmind
      rw [←hr0,has,hfix] at h
      linarith
    have hca : c=a := by rw [hr1,hba,has,hfix]
    have hda : d=a := by rw [hr2,hca,hba,has,hfix]
    exact ⟨hba.symm,hca.symm,hda.symm⟩
  have halt : a<s := by
    by_contra h
    have hsa : s<a := lt_of_le_of_ne (le_of_not_gt h) (Ne.symm has)
    have h := hprev a a d ha ha hmind
    rw [←hr0] at h
    have ht := (habove a hsa).2
    linarith
  have hbs : b ≤ s := by
    have h := hprev a a d ha ha hmind
    rw [←hr0] at h
    exact h.trans (hbelow a ha halt).2
  have hcs : s<c := by
    by_contra h
    have hcle : c≤s := le_of_not_gt h
    have hbc : b≤c := by
      have h := hprev b a b hb ha hminb
      rw [←hr1] at h
      exact (hdiaglo b hb hbs).1.trans h
    have hcd : c≤d := by
      have h := hprev c b c hc hb hbc
      rw [←hr2] at h
      exact (hdiaglo c hc hcle).1.trans h
    have had : a<F d d := by
      rcases lt_trichotomy d s with hds | hds | hds
      · exact hmind.trans_lt (hbelow d hd hds).1
      · rw [hds,hfix]
        exact halt
      · exact halt.trans_le (habove d hds).1
    have h := hprev d c d hd hc hcd
    rw [←hr3] at h
    linarith
  have hsd : s≤d := by
    have hbc : b≤c := hbs.trans hcs.le
    have h := hprev c b c hc hb hbc
    rw [←hr2] at h
    exact (habove c hcs).1.trans h
  have hdc : d<c := by
    by_contra h
    have hcd : c≤d := le_of_not_gt h
    have h := hprev d c d hd hc hcd
    rw [←hr3] at h
    have ht := (hdiaghi d hsd).1
    linarith
  have hab : a<b := by
    apply lt_of_le_of_ne hminb
    intro he
    have hca : c=F a a := by simpa only [←he] using hr1
    have ht := (hbelow a ha halt).2
    linarith
  have hleft : a*c < b*d := by
    have h := hprod b a b hb ha hab
    rw [←hr1] at h
    have h1 := mul_le_mul_of_nonneg_left (hdiaglo b hb hbs).2 hb.le
    have h2 := mul_le_mul_of_nonneg_left hsd hb.le
    linarith
  have hright : b*d < a*c := by
    have h := hprod d d c hd hd hdc
    rw [←hr3] at h
    have h1 := mul_le_mul_of_nonneg_right hbs hd.le
    have h2 := mul_le_mul_of_nonneg_left (hdiaghi d hsd).1 hd.le
    nlinarith
  linarith

/-- Rotating the minimum extends the order argument to every positive four-tuple. -/
theorem four_cycle_constant {F : ℝ → ℝ → ℝ} {s a b c d : ℝ}
    (hs : 0 < s) (ha : 0 < a) (hb : 0 < b) (hc : 0 < c) (hd : 0 < d)
    (hprev : ∀ x u v, 0 < x → 0 < u → u ≤ v → F x v ≤ F x u)
    (hprod : ∀ x u v, 0 < x → 0 < u → u < v → u*F x u < v*F x v)
    (hfix : F s s = s)
    (hbelow : ∀ x, 0 < x → x < s → x < F x x ∧ F x x ≤ s)
    (habove : ∀ x, s < x → s ≤ F x x ∧ F x x < x)
    (hr0 : b = F a d) (hr1 : c = F b a) (hr2 : d = F c b) (hr3 : a = F d c) :
    a=b ∧ a=c ∧ a=d := by
  let v : Fin 4 → ℝ := ![a,b,c,d]
  obtain ⟨i,_,hmin⟩ := Finset.exists_min_image Finset.univ v Finset.univ_nonempty
  have h0 := hmin 0 (Finset.mem_univ _)
  have h1 := hmin 1 (Finset.mem_univ _)
  have h2 := hmin 2 (Finset.mem_univ _)
  have h3 := hmin 3 (Finset.mem_univ _)
  fin_cases i
  all_goals norm_num [v] at h0 h1 h2 h3
  · exact four_cycle_min_constant hs ha hb hc hd hprev hprod hfix hbelow habove h1 h2 h3 hr0 hr1 hr2 hr3
  · have h := four_cycle_min_constant hs hb hc hd ha hprev hprod hfix hbelow habove h2 h3 h0 hr1 hr2 hr3 hr0
    exact ⟨h.2.2.symm,h.2.2.symm.trans h.1,h.2.2.symm.trans h.2.1⟩
  · have h := four_cycle_min_constant hs hc hd ha hb hprev hprod hfix hbelow habove h3 h0 h1 hr2 hr3 hr0 hr1
    exact ⟨h.2.1.symm.trans h.2.2,h.2.1.symm,h.2.1.symm.trans h.1⟩
  · have h := four_cycle_min_constant hs hd ha hb hc hprev hprod hfix hbelow habove h0 h1 h2 hr3 hr0 hr1 hr2
    exact ⟨h.1.symm.trans h.2.1,h.1.symm.trans h.2.2,h.1.symm⟩

#print axioms four_cycle_constant
end
end BDRS.FourCycleOrder
