import ReducedFourThreeDefectChecks

namespace BDRS.ReducedFourThree
open scoped BigOperators

theorem Enum_identity (o h : Controls) : Enum o h =
    (if o=h then (L96 : ℤ)^3 else 0)-∑ j, Cnum o j*Jnum j h := by
  let b : Fin 11 := ⟨o.val/4, by omega⟩
  let i : Fin 4 := ⟨o.val%4, by omega⟩
  have ho : defectRow b i = o := by apply Fin.ext; dsimp [defectRow, b, i]; omega
  have he : defectEntry o h := ho ▸ defect_rows b i h
  have hsum : (∑ i : Fin 6, Cnum o (activeRow h i)*Jnum (activeRow h i) h) =
      ∑ j : Controls, Cnum o j*Jnum j h := by
    let f := fun j : Controls => Cnum o j*Jnum j h
    calc
      _ = ∑ j ∈ Finset.univ.image (activeRow h), f j := by
        exact (Finset.sum_image (s := Finset.univ) (f := f) (g := activeRow h)
          (activeRows_injective h).injOn).symm
      _ = ∑ j : Controls, f j := by
        apply Finset.sum_subset (Finset.subset_univ _)
        intro j _ hj
        dsimp [f]
        simp only [zero_outside_activeRows h j (fun i hi =>
          hj (Finset.mem_image.mpr ⟨i, Finset.mem_univ _, hi⟩)), mul_zero]
  simpa only [defectEntry, hsum] using he

#print axioms Enum_identity
end BDRS.ReducedFourThree
