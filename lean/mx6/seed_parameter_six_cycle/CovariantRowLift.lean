import RealCovariantSix
import PositiveRowSplit

namespace BDRS.RealRotatingSix
open BDRS.Cycle BDRS.GroupedRows BDRS.PositiveRowSplit Filter
open scoped BigOperators Topology
noncomputable section
variable {I : Type*} [Fintype I] [Nonempty I] [DecidableEq I]

def rowMapTo (m : ℕ) (i : Fin m) : I :=
  if h : i.val<Fintype.card I then (Fintype.equivFin I).symm ⟨i.val,h⟩ else Classical.arbitrary I

lemma rowMapTo_surjective {m : ℕ} (hm : Fintype.card I≤m) :
    Function.Surjective (rowMapTo (I:=I) m) := by
  intro a
  refine ⟨⟨(Fintype.equivFin I a).val,lt_of_lt_of_le (Fintype.equivFin I a).isLt hm⟩,?_⟩
  simp [rowMapTo,(Fintype.equivFin I a).isLt]

/-- A positive actual matrix six-cycle and its least tail period survive every row subdivision.
The lifted rows can be duplicates; distinct-row extensions are a separate construction. -/
theorem counterexample_in_every_larger_row_count {q : C6 → ℝ} {K : I → C6 → ℝ} {r : I → ℝ}
    (hcert : CertifiedKernel q K r) {m : ℕ} (hm : Fintype.card I≤m) :
    ∃ M : Fin m → C6 → ℝ, ∃ ρ : Fin m → ℝ,
      (∀ i j, 0<M i j) ∧ (∀ i, 0<ρ i) ∧ (∀ j, 0<c j) ∧ (∀ j, 0 < initialV q j) ∧
      (∑ i, ρ i=1) ∧ (∑ j, c j=1) ∧
      (∀ n, ((bdrsStep ρ c)^[n+7] (M,initialV q)).1=((bdrsStep ρ c)^[n+1] (M,initialV q)).1) ∧
      Function.Injective (fun n : Fin 6 => ((bdrsStep ρ c)^[n.val+1] (M,initialV q)).1) ∧
      ¬ ∃ X : Fin m → C6 → ℝ,
        Tendsto (fun n => ((bdrsStep ρ c)^[n] (M,initialV q)).1) atTop (𝓝 X) := by
  letI : NeZero m := ⟨by have hh := Fintype.card_pos (α:=I); omega⟩
  rcases hcert with ⟨hN,hr,hc,hv,hmass,hcmass,horbit,hperiod,hinj,hbad⟩
  let N := input q K
  let g : Fin m → I := rowMapTo m
  let ρ : Fin m → ℝ := splitMass g r
  let M : Fin m → C6 → ℝ := groupedMatrix N g (fun _ => 1)
  have hg : Function.Surjective g := rowMapTo_surjective hm
  have hρ : ∀ i, 0<ρ i := splitMass_pos hg hr
  have hgroup : groupMass g ρ=r := groupMass_splitMass hg r
  have htail : ∀ n, ((bdrsStep ρ c)^[n+1] (M,initialV q)).1=lift g ρ (phase q K r n) := by
    intro n
    have hh := original_matrix_lift hN (fun _ => by norm_num : ∀ _ : Fin m, (0:ℝ)<1) hg hρ hc hv n
    rw [hgroup,horbit n] at hh
    exact hh
  have hpush : ∀ n, push g (((bdrsStep ρ c)^[n+1] (M,initialV q)).1)=phase q K r n := by
    intro n
    rw [htail n]
    exact push_lift (r:=ρ) hg hρ _
  refine ⟨M,ρ,?_,hρ,hc,hv,?_,hcmass,?_,?_,?_⟩
  · intro i j
    simpa only [M,groupedMatrix,one_mul] using hN (g i) j
  · change (∑ i, splitMass g r i)=1
    rw [splitMass_sum hg]
    exact hmass
  · intro n
    have hh := htail (n+6)
    rw [hperiod n] at hh
    simpa only [Nat.add_assoc] using hh.trans (htail n).symm
  · intro a b hab
    have hh := congrArg (push g) hab
    rw [hpush a.val,hpush b.val] at hh
    exact hinj hh
  · exact split_original_not_convergent hN hg hr hc hv hbad

#print axioms counterexample_in_every_larger_row_count
end
end BDRS.RealRotatingSix
