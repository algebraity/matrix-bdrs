import Mathlib.Analysis.Matrix.PosDef
import Mathlib.Tactic

namespace BDRS.StrictHermite
open Matrix
open scoped ComplexOrder
noncomputable section
set_option maxHeartbeats 0
variable {N : Type*} [Fintype N] [DecidableEq N]

def pencil (A B : Matrix N N ℝ) (x : ℝ) : Matrix N N ℝ := A+x • B

def pencilValue (A B : Matrix N N ℝ) (v : N → ℝ) (x : ℝ) : ℝ :=
  v ⬝ᵥ ((pencil A B x)⁻¹ *ᵥ v)

/-- The B-quadratic resolvent jet; its finite-pole interpretation is a later theorem. -/
def pencilJet (A B : Matrix N N ℝ) (v : N → ℝ) (x : ℝ) : ℝ :=
  let w := (pencil A B x)⁻¹ *ᵥ v
  w ⬝ᵥ (B *ᵥ w)

lemma pencil_posDef {A B : Matrix N N ℝ} {x : ℝ}
    (hA : A.PosDef) (hB : B.PosDef) (hx : 0 < x) : (pencil A B x).PosDef :=
  hA.add (hB.smul hx)

lemma resolvent_column {A B : Matrix N N ℝ} {v : N → ℝ} {x : ℝ} (i : N)
    (hA : A.PosDef) (hB : B.PosDef) (hx : 0 < x)
    (hcolumn : (pencil A B x) *ᵥ Pi.single i 1 = v) :
    (pencil A B x)⁻¹ *ᵥ v = Pi.single i 1 := by
  letI := Classical.choice (pencil_posDef hA hB hx).isUnit.nonempty_invertible
  exact Matrix.inv_mulVec_eq_vec hcolumn.symm

theorem pencilValue_at_column {A B : Matrix N N ℝ} {v : N → ℝ} {x : ℝ} (i : N)
    (hA : A.PosDef) (hB : B.PosDef) (hx : 0 < x)
    (hcolumn : (pencil A B x) *ᵥ Pi.single i 1 = v) :
    pencilValue A B v x = v i := by
  unfold pencilValue
  rw [resolvent_column i hA hB hx hcolumn]
  simp

theorem pencilJet_at_column {A B : Matrix N N ℝ} {v : N → ℝ} {x : ℝ} (i : N)
    (hA : A.PosDef) (hB : B.PosDef) (hx : 0 < x)
    (hcolumn : (pencil A B x) *ᵥ Pi.single i 1 = v) :
    pencilJet A B v x = B i i := by
  unfold pencilJet
  rw [resolvent_column i hA hB hx hcolumn]
  simp

/-- Correct total mass for the distinguished source v=B e0. -/
theorem source_mass {B : Matrix N N ℝ} (hB : B.PosDef) (i0 : N) :
    (B *ᵥ Pi.single i0 1) ⬝ᵥ (B⁻¹ *ᵥ (B *ᵥ Pi.single i0 1)) = B i0 i0 := by
  letI := Classical.choice hB.isUnit.nonempty_invertible
  rw [Matrix.inv_mulVec_eq_vec (u:=B *ᵥ Pi.single i0 1) rfl]
  simp

theorem pencilValue_pos {A B : Matrix N N ℝ} {v : N → ℝ} {x : ℝ}
    (hA : A.PosDef) (hB : B.PosDef) (hx : 0 < x) (hv : v ≠ 0) :
    0 < pencilValue A B v x := by
  simpa only [pencilValue,star_trivial] using
    (pencil_posDef hA hB hx).inv.dotProduct_mulVec_pos hv

#print axioms pencilValue_at_column
#print axioms pencilJet_at_column
#print axioms source_mass
#print axioms pencilValue_pos
end
end BDRS.StrictHermite
