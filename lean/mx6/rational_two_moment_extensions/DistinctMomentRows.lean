import MomentFamilySix
import AlternatingRows
import RetainedRowFacts

namespace BDRS.TwoMomentSix
open BDRS.OrbitBlocksSix
open scoped Fin.NatCast
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

lemma lowB_nat_injective : Function.Injective (lowB E O H C) := by
  intro i j hh
  have hp := (barEta_bounds E_pos O_pos H_pos C_pos).1
  have hi : (0:ℝ) < (i:ℝ)+2 := by positivity
  have hj : (0:ℝ) < (j:ℝ)+2 := by positivity
  have he : barEta E O H C/((i:ℝ)+2)=barEta E O H C/((j:ℝ)+2) := by
    unfold lowB at hh
    linarith
  have hc := (div_eq_div_iff (ne_of_gt hi) (ne_of_gt hj)).1 he
  have hij : (i:ℝ)=(j:ℝ) := by nlinarith
  exact_mod_cast hij

def tagB (n : ℕ) : Option (Fin (n+1)) → ℝ
  | none => 128
  | some i => lowB E O H C i.val
lemma tagB_gt_one (n : ℕ) (t : Option (Fin (n+1))) : 1 < tagB n t := by
  cases t with
  | none => norm_num [tagB]
  | some i => exact (lowB_bounds E_pos O_pos H_pos C_pos i.val).1
lemma tagB_injective (n : ℕ) : Function.Injective (tagB n) := by
  intro a b hh
  cases a with
  | none =>
    cases b with
    | none => rfl
    | some i =>
      have hu := (lowB_bounds E_pos O_pos H_pos C_pos i.val).2
      simp only [tagB] at hh
      linarith
  | some i =>
    cases b with
    | none =>
      have hu := (lowB_bounds E_pos O_pos H_pos C_pos i.val).2
      simp only [tagB] at hh
      linarith
    | some j =>
      simp only [tagB] at hh
      have hij : i=j := Fin.ext (lowB_nat_injective hh)
      exact congrArg some hij

abbrev SimpleRows (n : ℕ) (extra : Bool) := RetainedRows ⊕ ((Option (Fin (n+1)) × Fin 2) ⊕ Fin extra.toNat)
def simpleKernel (n : ℕ) (extra : Bool) : SimpleRows n extra → C6 → ℝ
  | .inl i,j => kernel retainedPeriod retainedSeed i j
  | .inr (.inl (t,s)),j => alternatingRow (tagB n t) s j
  | .inr (.inr _),_ => 1

def rowView (n : ℕ) (extra : Bool) : Rows (familyPeriod n extra) → SimpleRows n extra
  | ⟨.inl l,i⟩ => .inl ⟨l,i⟩
  | ⟨.inr (.inl _),i⟩ => .inr (.inl (none,i))
  | ⟨.inr (.inr (.inl l)),i⟩ => .inr (.inl (some l,i))
  | ⟨.inr (.inr (.inr l)),_⟩ => .inr (.inr l)
def rowUnview (n : ℕ) (extra : Bool) : SimpleRows n extra → Rows (familyPeriod n extra)
  | .inl ⟨l,i⟩ => ⟨.inl l,i⟩
  | .inr (.inl (none,i)) => ⟨.inr (.inl ()),i⟩
  | .inr (.inl (some l,i)) => ⟨.inr (.inr (.inl l)),i⟩
  | .inr (.inr l) => ⟨.inr (.inr (.inr l)),0⟩

lemma unview_view (n : ℕ) (extra : Bool) (i : Rows (familyPeriod n extra)) :
    rowUnview n extra (rowView n extra i)=i := by
  rcases i with ⟨l,i⟩
  rcases l with l|l
  · rfl
  rcases l with u|l
  · cases u
    rfl
  rcases l with l|l
  · rfl
  · change Fin 1 at i
    have hi : i=0 := Subsingleton.elim _ _
    subst i
    rfl
lemma rowView_injective (n : ℕ) (extra : Bool) : Function.Injective (rowView n extra) := by
  intro i h hh
  have he := congrArg (rowUnview n extra) hh
  simpa only [unview_view] using he

lemma family_kernel_view (n : ℕ) (extra : Bool) (i : Rows (familyPeriod n extra)) (j : C6) :
    kernel (familyPeriod n extra) (familySeed n extra) i j=simpleKernel n extra (rowView n extra i) j := by
  rcases i with ⟨l,i⟩
  rcases l with l|l
  · rfl
  rcases l with u|l
  · exact two_seed_alternating 128 i j
  rcases l with l|l
  · exact two_seed_alternating (lowB E O H C l.val) i j
  · rfl

lemma extra_index_unique (extra : Bool) (i h : Fin extra.toNat) : i=h := by
  cases extra
  · exact Fin.elim0 i
  · fin_cases i <;> fin_cases h <;> rfl

theorem simple_rows_separated (n : ℕ) (extra : Bool) (i h : SimpleRows n extra) (hih : i≠h) :
    ∃ j, simpleKernel n extra i j*simpleKernel n extra h 0≠
      simpleKernel n extra i 0*simpleKernel n extra h j := by
  rcases i with i|i
  · rcases h with h|h
    · apply retained_rows_separated i h
      exact fun hh => hih (congrArg Sum.inl hh)
    rcases h with ⟨t,s⟩|h
    · exact nonperiodic_separated (alternating_pos (lt_trans (by norm_num) (tagB_gt_one n t)) s 0)
        (retained_nonperiod_two i) (alternating_period_two (tagB n t) s)
    · exact nonperiodic_separated (by norm_num [simpleKernel]) (retained_nonperiod_two i) (fun _ => rfl)
  rcases i with ⟨t,s⟩|i
  · rcases h with h|h
    · apply separated_symmetric
      exact nonperiodic_separated (alternating_pos (lt_trans (by norm_num) (tagB_gt_one n t)) s 0)
        (retained_nonperiod_two h) (alternating_period_two (tagB n t) s)
    rcases h with ⟨u,v⟩|h
    · have hcase : tagB n t≠tagB n u ∨ s≠v := by
        by_cases hh : tagB n t=tagB n u
        · right
          intro hsv
          have htu := tagB_injective n hh
          subst u
          subst v
          exact hih rfl
        · exact Or.inl hh
      exact alternating_separated (tagB_gt_one n t) (tagB_gt_one n u) s v hcase
    · simpa only [simpleKernel,mul_one,one_mul] using alternating_not_constant (tagB_gt_one n t) s
  · rcases h with h|h
    · apply separated_symmetric
      exact nonperiodic_separated (by norm_num [simpleKernel]) (retained_nonperiod_two h) (fun _ => rfl)
    rcases h with ⟨t,s⟩|h
    · apply separated_symmetric
      simpa only [simpleKernel,mul_one,one_mul] using alternating_not_constant (tagB_gt_one n t) s
    · exfalso
      exact hih (congrArg (fun x => Sum.inr (Sum.inr x)) (extra_index_unique extra i h))

theorem family_rows_separated (n : ℕ) (extra : Bool) (i h : Rows (familyPeriod n extra)) (hih : i≠h) :
    ∃ j, kernel (familyPeriod n extra) (familySeed n extra) i j*
      kernel (familyPeriod n extra) (familySeed n extra) h 0-
      kernel (familyPeriod n extra) (familySeed n extra) i 0*
      kernel (familyPeriod n extra) (familySeed n extra) h j≠0 := by
  obtain ⟨j,hj⟩ := simple_rows_separated n extra (rowView n extra i) (rowView n extra h)
    (fun hh => hih (rowView_injective n extra hh))
  refine ⟨j,sub_ne_zero.mpr ?_⟩
  simpa only [family_kernel_view] using hj

#print axioms family_rows_separated
end
end BDRS.TwoMomentSix
