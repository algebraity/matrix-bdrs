import GroupedRowsOriginal

namespace BDRS.PositiveRowSplit
open BDRS.Cycle BDRS.ProjectiveReduction BDRS.GroupedRows Filter
open scoped BigOperators Topology
noncomputable section
variable {I L J : Type*} [Fintype I] [Fintype L] [Fintype J]
  [Nonempty I] [Nonempty L] [Nonempty J] [DecidableEq L]

def fiberCount (g : I → L) (l : L) : ℕ := (Finset.univ.filter (fun i => g i=l)).card
def splitMass (g : I → L) (R : L → ℝ) (i : I) : ℝ := R (g i)/(fiberCount g (g i):ℝ)

lemma fiberCount_pos {g : I → L} (hg : Function.Surjective g) (l : L) : 0<fiberCount g l := by
  apply Finset.card_pos.2
  obtain ⟨i,hi⟩ := hg l
  exact ⟨i,by simp [hi]⟩

lemma splitMass_pos {g : I → L} {R : L → ℝ} (hg : Function.Surjective g) (hR : ∀ l, 0<R l) (i : I) :
    0<splitMass g R i := by
  apply div_pos (hR (g i))
  exact_mod_cast fiberCount_pos hg (g i)

/-- Uniform positive subdivision of each prescribed row mass has exactly the original grouped mass. -/
theorem groupMass_splitMass {g : I → L} (hg : Function.Surjective g) (R : L → ℝ) :
    groupMass g (splitMass g R)=R := by
  funext l
  have hcount : (fiberCount g l:ℝ)≠0 := ne_of_gt (by exact_mod_cast fiberCount_pos hg l)
  calc
    groupMass g (splitMass g R) l=
        ∑ i ∈ Finset.univ.filter (fun i => g i=l), R l/(fiberCount g l:ℝ) := by
      unfold groupMass splitMass
      rw [Finset.sum_filter]
      apply Finset.sum_congr rfl
      intro i _
      by_cases hi : g i=l
      · simp [hi]
      · simp [hi]
    _ = (fiberCount g l:ℝ)*(R l/(fiberCount g l:ℝ)) := by simp [fiberCount]
    _ = R l := by field_simp [hcount]

theorem splitMass_sum {g : I → L} (hg : Function.Surjective g) (R : L → ℝ) :
    (∑ i, splitMass g R i)=∑ l, R l := by
  rw [←groupMass_sum g (splitMass g R),groupMass_splitMass hg]

/-- Every positive row subdivision preserves the valid-start failure of the original matrix iteration. -/
theorem split_original_not_convergent {N : L → J → ℝ} {g : I → L} {R : L → ℝ} {c v : J → ℝ}
    (hN : ∀ l j, 0<N l j) (hg : Function.Surjective g) (hR : ∀ l, 0<R l)
    (hc : ∀ j, 0<c j) (hv : ∀ j, 0<v j)
    (hbad : ¬ ∃ Y : L → J → ℝ, Tendsto (fun n => ((bdrsStep R c)^[n] (N,v)).1) atTop (𝓝 Y)) :
    ¬ ∃ X : I → J → ℝ,
      Tendsto (fun n => ((bdrsStep (splitMass g R) c)^[n] (groupedMatrix N g (fun _ => 1),v)).1) atTop (𝓝 X) := by
  intro h
  have hh := (original_convergence_iff hN (fun _ => by norm_num : ∀ _ : I, (0:ℝ)<1)
    hg (splitMass_pos hg hR) hc hv).1 h
  rw [groupMass_splitMass hg] at hh
  exact hbad hh

#print axioms groupMass_splitMass
#print axioms split_original_not_convergent
end
end BDRS.PositiveRowSplit
