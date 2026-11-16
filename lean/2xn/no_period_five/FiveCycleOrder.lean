import Mathlib.Tactic

namespace BDRS.FiveCycleOrder
noncomputable section

/-- A minimum in slot zero and a maximum in slot three force a positive five-cycle constant. -/
theorem five_cycle_minmax_constant {F : ℝ → ℝ → ℝ} {s a b c d e : ℝ}
    (hs : 0<s) (ha : 0<a) (hb : 0<b) (hc : 0<c) (hd : 0<d) (he : 0<e)
    (hprev : ∀ x u v, 0<x → 0<u → u≤v → F x v≤F x u)
    (hprod : ∀ x u v, 0<x → 0<u → u<v → u*F x u<v*F x v)
    (hfix : F s s=s)
    (hbelow : ∀ x, 0<x → x<s → x<F x x ∧ F x x≤s)
    (habove : ∀ x, s<x → s≤F x x ∧ F x x<x)
    (hmono : ∀ x y, 0<x → 0<y → x≤y → F x x≤F y y)
    (hminb : a≤b) (hminc : a≤c) (hmind : a≤d) (hmine : a≤e)
    (hmaxa : a≤d) (hmaxb : b≤d) (hmaxc : c≤d) (hmaxe : e≤d)
    (hr0 : b=F a e) (hr1 : c=F b a) (hr2 : d=F c b) (hr3 : e=F d c) (hr4 : a=F e d) :
    a=b ∧ a=c ∧ a=d ∧ a=e := by
  have hdiaglo : ∀ x, 0<x → x≤s → x≤F x x ∧ F x x≤s := by
    intro x hx hxs
    rcases hxs.eq_or_lt with h | h
    · subst x
      rw [hfix]
      exact ⟨le_rfl,le_rfl⟩
    · exact ⟨(hbelow x hx h).1.le,(hbelow x hx h).2⟩
  have hdiaghi : ∀ x, s≤x → s≤F x x ∧ F x x≤x := by
    intro x hxs
    rcases hxs.eq_or_lt with h | h
    · rw [←h,hfix]
      exact ⟨le_rfl,le_rfl⟩
    · exact ⟨(habove x h).1,(habove x h).2.le⟩
  have hprodle : ∀ x u v, 0<x → 0<u → u≤v → u*F x u≤v*F x v := by
    intro x u v hx hu huv
    rcases huv.eq_or_lt with h | h
    · subst v
      exact le_rfl
    · exact (hprod x u v hx hu h).le
  by_cases has : a=s
  · have hba : b=a := by
      have h := hprev a a e ha ha hmine
      rw [←hr0,has,hfix] at h
      linarith
    have hca : c=a := by rw [hr1,hba,has,hfix]
    have hda : d=a := by rw [hr2,hca,hba,has,hfix]
    have hea : e=a := by rw [hr3,hda,hca,has,hfix]
    exact ⟨hba.symm,hca.symm,hda.symm,hea.symm⟩
  have halt : a<s := by
    by_contra h
    have hsa : s<a := lt_of_le_of_ne (le_of_not_gt h) (Ne.symm has)
    have h := hprev a a e ha ha hmine
    rw [←hr0] at h
    have ht := (habove a hsa).2
    linarith
  have hbs : b≤s := by
    have h := hprev a a e ha ha hmine
    rw [←hr0] at h
    exact h.trans (hbelow a ha halt).2
  have hds : s<d := by
    by_contra h
    have hds : d≤s := le_of_not_gt h
    have hde : F d d≤e := by simpa only [←hr3] using hprev d c d hd hc hmaxc
    rcases hds.eq_or_lt with h | h
    · have hes : e=s := by
        rw [h,hfix] at hde
        linarith
      have has' : a=s := by rw [hr4,h,hes,hfix]
      linarith
    · have ht := (hbelow d hd h).1
      linarith
  have hbc : b≤c := by
    have h := hprev b a b hb ha hminb
    rw [←hr1] at h
    exact (hdiaglo b hb hbs).1.trans h
  have hse : s≤e := by
    have h := hprev d c d hd hc hmaxc
    rw [←hr3] at h
    exact (habove d hds).1.trans h
  have hed : e<d := by
    apply lt_of_le_of_ne hmaxe
    intro heq
    have haa : a=F d d := by simpa only [heq] using hr4
    have ht := (habove d hds).1
    linarith
  have hA : a*c≤b*F b b := by
    have h := hprodle b a b hb ha hminb
    rwa [←hr1] at h
  have hE : e*F e e<a*d := by
    have h := hprod e e d he he hed
    rw [←hr4] at h
    nlinarith
  have hstrict : c*e*F e e<b*d*F b b := by
    have h1 := mul_lt_mul_of_pos_left hE hc
    have h2 := mul_le_mul_of_nonneg_right hA hd.le
    nlinarith
  have hT : F b b≤F e e := hmono b e hb he (hbs.trans hse)
  have hTe : 0<F e e := hs.trans_le (hdiaghi e hse).1
  have hcebd : c*e<b*d := by
    have h := mul_le_mul_of_nonneg_left hT (mul_pos hb hd).le
    have hlt : c*e*F e e<b*d*F e e := lt_of_lt_of_le hstrict h
    exact (mul_lt_mul_iff_left₀ hTe).1 hlt
  have hmiddle : b*d≤c*F c c := by
    have h := hprodle c b c hc hb hbc
    rwa [←hr2] at h
  have hTc : F c c≤e := by
    have h := hmono c d hc hd hmaxc
    have hh := hprev d c d hd hc hmaxc
    rw [←hr3] at hh
    exact h.trans hh
  have hother := mul_le_mul_of_nonneg_left hTc hc.le
  nlinarith

#print axioms five_cycle_minmax_constant
end
end BDRS.FiveCycleOrder
