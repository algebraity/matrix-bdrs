import DistinctMomentRows

namespace BDRS.TwoMomentSix
open BDRS.OrbitBlocksSix
open scoped Fin.NatCast
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

lemma high_ratio_enclosures (s : Fin 2) (j h : C6) :
    BDRS.Cycle.Witness24Reduced.ratioLower j h≤alternatingRow 128 s j/alternatingRow 128 s h ∧
    alternatingRow 128 s j/alternatingRow 128 s h≤BDRS.Cycle.Witness24Reduced.ratioUpper j h := by
  fin_cases s <;> fin_cases j <;> fin_cases h <;>
    norm_num [alternatingRow,BDRS.Cycle.Witness24Reduced.ratioLower,BDRS.Cycle.Witness24Reduced.ratioUpper]

lemma simple_ratio_enclosures (n : ℕ) (extra : Bool) (i : SimpleRows n extra) (j h : C6) :
    BDRS.Cycle.Witness24Reduced.ratioLower j h≤simpleKernel n extra i j/simpleKernel n extra i h ∧
    simpleKernel n extra i j/simpleKernel n extra i h≤BDRS.Cycle.Witness24Reduced.ratioUpper j h := by
  rcases i with i|i
  · exact retained_ratio_enclosures i j h
  rcases i with ⟨t,s⟩|i
  · cases t with
    | none => exact high_ratio_enclosures s j h
    | some l =>
      change BDRS.Cycle.Witness24Reduced.ratioLower j h≤
        alternatingRow (lowB E O H C l.val) s j/alternatingRow (lowB E O H C l.val) s h ∧
        alternatingRow (lowB E O H C l.val) s j/alternatingRow (lowB E O H C l.val) s h≤
        BDRS.Cycle.Witness24Reduced.ratioUpper j h
      obtain ⟨hb,hbu⟩ := lowB_bounds E_pos O_pos H_pos C_pos l.val
      by_cases hjh : j=h
      · subst h
        rw [div_self (ne_of_gt (alternating_pos (by linarith) s j))]
        fin_cases j <;> norm_num [BDRS.Cycle.Witness24Reduced.ratioLower,BDRS.Cycle.Witness24Reduced.ratioUpper]
      · obtain ⟨hlo,hhi⟩ := alternating_low_ratio hb hbu s j h
        obtain ⟨hslo,hshi⟩ := source_envelopes_contain_low j h hjh
        exact ⟨hslo.trans hlo,hhi.trans hshi⟩
  · change BDRS.Cycle.Witness24Reduced.ratioLower j h≤1/1 ∧ 1/1≤BDRS.Cycle.Witness24Reduced.ratioUpper j h
    fin_cases j <;> fin_cases h <;>
      norm_num [BDRS.Cycle.Witness24Reduced.ratioLower,BDRS.Cycle.Witness24Reduced.ratioUpper]

lemma family_ratio_enclosures (n : ℕ) (extra : Bool) (i : Rows (familyPeriod n extra)) (j h : C6) :
    BDRS.Cycle.Witness24Reduced.ratioLower j h≤
      kernel (familyPeriod n extra) (familySeed n extra) i j/kernel (familyPeriod n extra) (familySeed n extra) i h ∧
    kernel (familyPeriod n extra) (familySeed n extra) i j/kernel (familyPeriod n extra) (familySeed n extra) i h≤
      BDRS.Cycle.Witness24Reduced.ratioUpper j h := by
  simpa only [family_kernel_view] using simple_ratio_enclosures n extra (rowView n extra i) j h

theorem family_kernel_crossratio_bound (n : ℕ) (extra : Bool)
    (i l : Rows (familyPeriod n extra)) (j h : C6) :
    kernel (familyPeriod n extra) (familySeed n extra) i j*kernel (familyPeriod n extra) (familySeed n extra) l h/
      (kernel (familyPeriod n extra) (familySeed n extra) i h*kernel (familyPeriod n extra) (familySeed n extra) l j)≤(2:ℝ)^64 := by
  let K := kernel (familyPeriod n extra) (familySeed n extra)
  have hK : ∀ i j, 0 < K i j := kernel_pos (family_seed_pos n extra)
  have ha := (family_ratio_enclosures n extra i j h).2
  have hb := (family_ratio_enclosures n extra l j h).1
  have hlo := BDRS.Cycle.Witness24Reduced.ratioLower_pos j h
  have hhi := BDRS.Cycle.Witness24Reduced.ratioUpper_pos j h
  have ha' := mul_le_mul_of_nonneg_left ha hlo.le
  have hb' := mul_le_mul_of_nonneg_left hb hhi.le
  have hquot : (K i j/K i h)/(K l j/K l h)≤
      BDRS.Cycle.Witness24Reduced.ratioUpper j h/BDRS.Cycle.Witness24Reduced.ratioLower j h :=
    (div_le_div_iff₀ (div_pos (hK l j) (hK l h)) hlo).2 (by nlinarith)
  have heq : K i j*K l h/(K i h*K l j)=(K i j/K i h)/(K l j/K l h) := by
    field_simp [ne_of_gt (hK i h),ne_of_gt (hK l j),ne_of_gt (hK l h)]
  change K i j*K l h/(K i h*K l j)≤(2:ℝ)^64
  rw [heq]
  exact hquot.trans (BDRS.Cycle.Witness24Reduced.enclosure_width j h)

def attainingRowA (n : ℕ) (extra : Bool) : Rows (familyPeriod n extra) := ⟨.inl 2,0⟩
def attainingRowB (n : ℕ) (extra : Bool) : Rows (familyPeriod n extra) := ⟨.inl 2,2⟩
theorem family_kernel_crossratio_attained (n : ℕ) (extra : Bool) :
    kernel (familyPeriod n extra) (familySeed n extra) (attainingRowA n extra) 4*
      kernel (familyPeriod n extra) (familySeed n extra) (attainingRowB n extra) 0/
      (kernel (familyPeriod n extra) (familySeed n extra) (attainingRowA n extra) 0*
       kernel (familyPeriod n extra) (familySeed n extra) (attainingRowB n extra) 4)=(2:ℝ)^64 := by
  change kernel retainedPeriod retainedSeed ⟨2,0⟩ 4*kernel retainedPeriod retainedSeed ⟨2,2⟩ 0/
    (kernel retainedPeriod retainedSeed ⟨2,0⟩ 0*kernel retainedPeriod retainedSeed ⟨2,2⟩ 4)=(2:ℝ)^64
  have hNat : retainedKernelNat ⟨2,0⟩ 4*retainedKernelNat ⟨2,2⟩ 0=
      (2^64:ℕ)*(retainedKernelNat ⟨2,0⟩ 0*retainedKernelNat ⟨2,2⟩ 4) := by decide +kernel
  have hpos := mul_pos (kernel_pos retained_seed_pos ⟨2,0⟩ 0) (kernel_pos retained_seed_pos ⟨2,2⟩ 4)
  apply (div_eq_iff (ne_of_gt hpos)).2
  simpa only [Nat.cast_mul,Nat.cast_pow,Nat.cast_ofNat,retained_kernel_cast] using
    congrArg (fun a : ℕ => (a:ℝ)) hNat

lemma input_crossratio_eq {I : Type*} {q : C6 → ℝ} {K : I → C6 → ℝ}
    (hq : ∀ j, 0 < q j) (hK : ∀ i j, 0 < K i j) (i l : I) (j h : C6) :
    BDRS.RealRotatingSix.input q K i j*BDRS.RealRotatingSix.input q K l h/
      (BDRS.RealRotatingSix.input q K i h*BDRS.RealRotatingSix.input q K l j)=K i j*K l h/(K i h*K l j) := by
  unfold BDRS.RealRotatingSix.input
  field_simp [ne_of_gt (hK i h),ne_of_gt (hK l j),
    ne_of_gt (BDRS.RealRotatingSix.Q_pos hq 1 j),ne_of_gt (BDRS.RealRotatingSix.Q_pos hq 1 h)]
  <;> ring

#print axioms family_kernel_crossratio_bound
#print axioms family_kernel_crossratio_attained
end
end BDRS.TwoMomentSix
