import ThirtyThreeSixData
import ShootingIntegerCenter

namespace BDRS.ThirtyThreeSix
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def selectorEntry (o h : Controls) : Prop := Jnum o h =
    BDRS.Shooting.centerInt
      (fun i j => (p96 (phase o) i j : ℤ))
      (fun i => (w96 (phase o) i 5 : ℤ))
      (fun i => (w96 (phase o) i ⟨(column o).val, by omega⟩ : ℤ))
      (cur (phase o)) (prev (phase o)) (next o) (L96 : ℤ) h

-- Check one phase at a time to keep kernel reduction within the build memory limit.
private theorem selector_phase_0 : ∀ j : Fin 5, ∀ h : Controls,
    selectorEntry (slot (0 : Times) j) h := by
  simp only [selectorEntry]
  decide +kernel

private theorem selector_phase_1 : ∀ j : Fin 5, ∀ h : Controls,
    selectorEntry (slot (1 : Times) j) h := by
  simp only [selectorEntry]
  decide +kernel

private theorem selector_phase_2 : ∀ j : Fin 5, ∀ h : Controls,
    selectorEntry (slot (2 : Times) j) h := by
  simp only [selectorEntry]
  decide +kernel

private theorem selector_phase_3 : ∀ j : Fin 5, ∀ h : Controls,
    selectorEntry (slot (3 : Times) j) h := by
  simp only [selectorEntry]
  decide +kernel

private theorem selector_phase_4 : ∀ j : Fin 5, ∀ h : Controls,
    selectorEntry (slot (4 : Times) j) h := by
  simp only [selectorEntry]
  decide +kernel

private theorem selector_phase_5 : ∀ j : Fin 5, ∀ h : Controls,
    selectorEntry (slot (5 : Times) j) h := by
  simp only [selectorEntry]
  decide +kernel

lemma slot_phase_column (o : Controls) : slot (phase o) (column o) = o := by
  apply Fin.ext
  dsimp [slot, phase, column]
  omega

theorem Jnum_selector_identity : ∀ o h, Jnum o h =
    BDRS.Shooting.centerInt
      (fun i j => (p96 (phase o) i j : ℤ))
      (fun i => (w96 (phase o) i 5 : ℤ))
      (fun i => (w96 (phase o) i ⟨(column o).val, by omega⟩ : ℤ))
      (cur (phase o)) (prev (phase o)) (next o) (L96 : ℤ) h := by
  intro o h
  have hrows : ∀ (t : Times) (j : Fin 5) (h : Controls), selectorEntry (slot t j) h := by
    intro t
    fin_cases t
    · exact selector_phase_0
    · exact selector_phase_1
    · exact selector_phase_2
    · exact selector_phase_3
    · exact selector_phase_4
    · exact selector_phase_5
  have he := hrows (phase o) (column o) h
  rw [slot_phase_column] at he
  exact he

#print axioms Jnum_selector_identity
end BDRS.ThirtyThreeSix
